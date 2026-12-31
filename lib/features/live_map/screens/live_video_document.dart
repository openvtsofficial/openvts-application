// Local, self-contained WebRTC page. The reserved HTTPS base gives WebView a
// secure context for getUserMedia. No credentials or API access enter the page.
const cameraOrigin = 'https://openvts-camera.invalid/';
const liveCameraDocument = r'''
<!doctype html>
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; media-src blob:; base-uri 'none'; form-action 'none'">
<style>html,body,video{width:100%;height:100%;margin:0;display:block;background:black;object-fit:contain;overflow:hidden}</style>
<video muted autoplay playsinline></video>
<script>
const video=document.querySelector('video'), media=new MediaStream();
let peer,monitor,closed=false,paused=false,previous=0,rendered=0,talk=null,disconnect;
let revision=0,afterSeek=0,fresh=0,preview=false;
const send=(kind,fields={})=>{
  if(!closed)OpenVtsCamera.postMessage(JSON.stringify({kind,...fields}));
};
async function offer(pc){
  await pc.setLocalDescription(await pc.createOffer());
  if(pc.iceGatheringState!=='complete')await new Promise(resolve=>{
    const done=()=>{pc.removeEventListener('icegatheringstatechange',onchange);clearTimeout(timeout);resolve();};
    const onchange=()=>{if(pc.iceGatheringState==='complete')done();};
    const timeout=setTimeout(done,8000);
    pc.addEventListener('icegatheringstatechange',onchange);
    onchange();
  });
  return pc.localDescription.sdp;
}
function stopTalk(){
  const old=talk;
  talk=null;
  if(!old)return;
  clearTimeout(old.check);
  clearTimeout(old.interrupted);
  if(old.stream)old.stream.getTracks().forEach(track=>track.stop());
  if(old.pc)old.pc.close();
}
function talkFailed(intent,denied=false){
  if(talk!==intent)return;
  stopTalk();
  send('talkFailed',{token:intent.token,denied});
}
// ICE can connect even when Android cannot supply a recording device.
// Confirm the first outgoing audio packet, without requiring audible speech.
// The Dart startup deadline bounds retries. No polling after activation.
async function confirmTalk(intent,sender){
  if(talk!==intent||intent.active)return;
  try{
    const stats=await intent.pc.getStats();
    if(talk!==intent||intent.pc.connectionState!=='connected')return;
    const track=sender.track;
    if(!track||track.readyState!=='live')return talkFailed(intent);
    if(track.enabled&&!track.muted&&[...stats.values()].some(s=>
        s.type==='outbound-rtp'&&s.packetsSent>0&&s.bytesSent>0)){
      intent.active=true;
      send('talkActive',{token:intent.token});
      return;
    }
    intent.check=setTimeout(()=>confirmTalk(intent,sender),250);
  }catch(_){talkFailed(intent);}
}
async function startTalk(token){
  stopTalk();
  const intent=talk={token};
  try{
    const pcma=RTCRtpSender.getCapabilities('audio').codecs.find(c=>c.mimeType.toLowerCase()==='audio/pcma');
    if(!pcma)throw Error();
    // Set gain control at capture time. Some Android WebViews ignore a later
    // change and amplify the sound returning from a nearby dashcam speaker.
    const stream=await navigator.mediaDevices.getUserMedia({audio:{
      echoCancellation:true,noiseSuppression:true,autoGainControl:false
    }});
    if(closed||intent!==talk){stream.getTracks().forEach(t=>t.stop());return;}
    intent.stream=stream;
    const track=stream.getAudioTracks()[0];
    track.onended=()=>talkFailed(intent);
    track.onmute=()=>{
      clearTimeout(intent.interrupted);
      intent.interrupted=setTimeout(()=>{if(track.muted)talkFailed(intent);},5000);
    };
    track.onunmute=()=>clearTimeout(intent.interrupted);
    const pc=intent.pc=new RTCPeerConnection({iceServers:[]});
    const tx=pc.addTransceiver(track,{direction:'sendonly',streams:[stream]});
    tx.setCodecPreferences([pcma]);
    pc.onconnectionstatechange=()=>{
      if(intent!==talk)return;
      if(pc.connectionState==='connected')confirmTalk(intent,tx.sender);
      if(['disconnected','failed','closed'].includes(pc.connectionState))talkFailed(intent);
    };
    const sdp=await offer(pc);
    if(intent===talk)send('talkOffer',{token,sdp});
  }catch(error){talkFailed(intent,error.name==='NotAllowedError');}
}
async function talkAnswer(token,sdp){
  const intent=talk;
  if(!intent||intent.token!==token)return;
  try{await intent.pc.setRemoteDescription({type:'answer',sdp});}
  catch(_){talkFailed(intent);}
}
function release(){
  closed=true;
  stopTalk();
  clearInterval(monitor);
  clearTimeout(disconnect);
  if(peer)peer.close();
  for(const track of media.getTracks())track.stop();
  video.srcObject=null;
}
window.addEventListener('pagehide',release);
function setVolume(level,still=preview){
  preview=still;
  video.volume=Math.min(1,Math.max(0,level));
  video.muted=preview||level<=0;
  if(!paused&&video.srcObject)playVideo();
}
function pauseVideo(){
  paused=true;
  video.pause();
}
function playVideo(){
  paused=false;
  video.play().catch(error=>{
    if(error.name==='AbortError'||paused||closed)return;
    if(!video.muted){
      video.muted=true;
      send('muted');
      playVideo();
    }else send('blocked');
  });
}
// A seek acknowledgement means the recorder accepted the command. The
// browser can still present the last paused frame before the new RTP arrives.
// Ignore that repaint and any packets buffered before the acknowledgement.
function playWindow(id,still,level){
  revision=id;
  preview=still;
  afterSeek=performance.now();
  fresh=0;
  previous=frameCount();
  video.muted=preview||level<=0;
  playVideo();
}
function frameCount(){
  if(video.requestVideoFrameCallback)return rendered;
  return video.getVideoPlaybackQuality?.().totalVideoFrames||video.webkitDecodedFrameCount||0;
}
function frame(now,metadata){
  rendered++;
  if(afterSeek && (metadata.receiveTime==null||metadata.receiveTime>=afterSeek))fresh++;
  if(!closed)video.requestVideoFrameCallback(frame);
}
async function answer(sdp){
  try{
    await peer.setRemoteDescription({type:'answer',sdp});
    if(closed)return;
    if(video.requestVideoFrameCallback)video.requestVideoFrameCallback(frame);
    monitor=setInterval(()=>{
      if(paused||video.paused||!video.videoWidth||video.readyState<2)return;
      const count=frameCount();
      if(count<=previous)return;
      if(afterSeek){
        const newFrames=video.requestVideoFrameCallback?fresh:count-previous;
        if(newFrames<2)return;
        afterSeek=0;
      }
      previous=count;
      send('frames',{revision,count,width:video.videoWidth,height:video.videoHeight});
    },500);
  }catch(_){send('failed');}
}
(async()=>{
 try {
  peer=new RTCPeerConnection({iceServers:[]});
  peer.addTransceiver('video',{direction:'recvonly'});
  peer.addTransceiver('audio',{direction:'recvonly'});
  peer.ontrack=e=>{
    const track=e.track;
    const attach=()=>{
      if(closed||media.getTrackById(track.id))return;
      media.addTrack(track);
      video.srcObject=media;
      if(!paused)playVideo();
    };
    // A negotiated but silent audio channel must never hold up video.
    if(track.kind==='video'||!track.muted)attach();
    if(track.kind==='audio')track.onunmute=attach;
  };
  peer.onconnectionstatechange=()=>{
    clearTimeout(disconnect);
    if(peer.connectionState==='failed')send('failed');
    if(peer.connectionState==='disconnected')disconnect=setTimeout(()=>{
      if(peer.connectionState==='disconnected')send('failed');
    },5000);
  };
  const sdp=await offer(peer);
  const network=navigator.connection;
  const preferHd=!!network&&!network.saveData&&network.downlink>=4&&
    !['2g','3g'].includes(network.effectiveType)&&
    (!navigator.deviceMemory||navigator.deviceMemory>4)&&
    (!navigator.hardwareConcurrency||navigator.hardwareConcurrency>4);
  if(!closed)send('offer',{sdp,preferHd});
 }catch(_){send('failed');}
})();
</script>
''';
