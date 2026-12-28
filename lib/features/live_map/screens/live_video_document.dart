// Self-contained receive-only surface. Credentials, viewer IDs and all API
// operations stay in Dart. Playback is measured from video frames, not audio.
const liveCameraDocument = r'''
<!doctype html>
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; media-src blob:; base-uri 'none'; form-action 'none'">
<style>html,body,video{width:100%;height:100%;margin:0;display:block;background:black;object-fit:contain}</style>
<video muted autoplay playsinline></video>
<script>
const video=document.querySelector('video'), media=new MediaStream();
let peer,monitor,closed=false,paused=false,previous=0,rendered=0;
const send=(kind,fields={})=>{
  if(!closed)OpenVtsCamera.postMessage(JSON.stringify({kind,...fields}));
};
function release(){
  closed=true;
  clearInterval(monitor);
  if(peer)peer.close();
  for(const track of media.getTracks())track.stop();
  video.srcObject=null;
}
function pauseVideo(){
  paused=true;
  video.pause();
}
function playVideo(){
  paused=false;
  video.play().catch(error=>{if(error.name!=='AbortError'&&!paused)send('blocked');});
}
function frame(){
  rendered++;
  if(!closed)video.requestVideoFrameCallback(frame);
}
async function answer(sdp){
  try{
    await peer.setRemoteDescription({type:'answer',sdp});
    if(closed)return;
    if(video.requestVideoFrameCallback)video.requestVideoFrameCallback(frame);
    monitor=setInterval(()=>{
      if(paused||video.paused||!video.videoWidth||video.readyState<2)return;
      const count=rendered||video.getVideoPlaybackQuality?.().totalVideoFrames||video.webkitDecodedFrameCount||0;
      if(count<=previous)return;
      previous=count;
      send('frames',{count,width:video.videoWidth,height:video.videoHeight});
    },500);
  }catch(_){send('failed');}
}
(async()=>{
 try {
  peer=new RTCPeerConnection({iceServers:[]});
  peer.addTransceiver('video',{direction:'recvonly'});
  peer.addTransceiver('audio',{direction:'recvonly'});
  peer.ontrack=e=>{
    media.addTrack(e.track);
    if(!video.srcObject)video.srcObject=media;
    if(!paused)playVideo();
  };
  peer.onconnectionstatechange=()=>{
    if(peer.connectionState==='failed')send('failed');
  };
  video.onclick=()=>{if(!paused)playVideo();};
  await peer.setLocalDescription(await peer.createOffer());
  if(peer.iceGatheringState!=='complete')await new Promise(resolve=>{
    const done=()=>{peer.removeEventListener('icegatheringstatechange',onchange);clearTimeout(timeout);resolve();};
    const onchange=()=>{if(peer.iceGatheringState==='complete')done();};
    const timeout=setTimeout(done,8000);
    peer.addEventListener('icegatheringstatechange',onchange);
    onchange();
  });
  if(!closed)send('offer',{sdp:peer.localDescription.sdp});
 }catch(_){send('failed');}
})();
</script>
''';
