#!/bin/sh
if [ "$RELAY_HOME" = "1" ]; then
  node -e '
const https=require("https"),fs=require("fs"),zlib=require("zlib");
const url="https://github.com/MetaCubeX/mihomo/releases/download/v1.19.35/mihomo-linux-amd64-compatible-v1.19.35.gz";
function get(u,n){https.get(u,{headers:{"User-Agent":"node"}},r=>{
  if(r.statusCode>=300&&r.statusCode<400&&n<5)return get(r.headers.location,n+1);
  if(r.statusCode!==200){console.error("mihomo download status",r.statusCode);process.exit(1);}
  const out=fs.createWriteStream("./mihomo");
  r.pipe(zlib.createGunzip()).pipe(out);
  out.on("finish",()=>{fs.chmodSync("./mihomo",0o755);console.log("mihomo downloaded");});
}).on("error",e=>{console.error("mihomo download error",e.message);process.exit(1);});}
get(url,0);
' && sed "s/__UUID__/$UUID/g" mihomo-relay.yaml > /tmp/mihomo-relay.yaml && ./mihomo -f /tmp/mihomo-relay.yaml &
fi
exec node server.js
