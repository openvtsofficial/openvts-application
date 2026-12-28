// Self-contained playback surface. Only SDP crosses the bridge. Authentication,
// viewer identity and network requests stay in the Dart API client.
const liveCameraDocument = r'''
<!doctype html>
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; media-src blob:; base-uri 'none'; form-action 'none'">
<style>html,body,video{width:100%;height:100%;margin:0;display:block;background:black;object-fit:contain}</style>
<video muted autoplay playsinline></video>
<script>
const video=document.querySelector('video');
let peer,monitor;
const send=(kind,sdp)=>OpenVtsCamera.postMessage(JSON.stringify({kind,sdp}));
function release(){
  clearInterval(monitor);
  if(peer)peer.close();
  video.srcObject=null;
}
async function answer(sdp){
  try{await peer.setRemoteDescription({type:'answer',sdp});}catch(_){send('failed');}
}
(async()=>{
 try {
  peer=new RTCPeerConnection({iceServers:[]});
  peer.addTransceiver('video',{direction:'recvonly'});
  peer.addTransceiver('audio',{direction:'recvonly'});
  const media=new MediaStream();
  peer.ontrack=e=>{
    media.addTrack(e.track);
    if(!video.srcObject)video.srcObject=media;
    video.play().catch(()=>{});
  };
  peer.onconnectionstatechange=()=>{
    if(peer.connectionState==='failed')send('failed');
  };
  video.onplaying=()=>{
    if(!video.videoWidth)return;
    send('playing');
    let previous=-1,stall=0;
    clearInterval(monitor);
    monitor=setInterval(()=>{
       const frames=video.getVideoPlaybackQuality?.().totalVideoFrames ?? video.currentTime;
       if(frames!==previous){previous=frames;stall=0;}
       else if(++stall>=4){clearInterval(monitor);send('failed');}
    },3000);
  };
  video.onclick=()=>video.play().catch(()=>send('failed'));
  await peer.setLocalDescription(await peer.createOffer());
  if(peer.iceGatheringState!=='complete')await new Promise(resolve=>{
    const done=()=>{peer.removeEventListener('icegatheringstatechange',onchange);clearTimeout(timeout);resolve();};
    const onchange=()=>{if(peer.iceGatheringState==='complete')done();};
    const timeout=setTimeout(done,8000);
    peer.addEventListener('icegatheringstatechange',onchange);
    onchange();
  });
  if(peer.signalingState!=='closed')send('offer',peer.localDescription.sdp);
 }catch(_){send('failed');}
})();
</script>
''';
