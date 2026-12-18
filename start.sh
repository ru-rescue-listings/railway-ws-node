#!/bin/sh
if [ "$RELAY_HOME" = "1" ]; then
  if [ ! -x ./mihomo ]; then
    curl -fsSL https://github.com/MetaCubeX/mihomo/releases/download/v1.19.35/mihomo-linux-amd64-compatible-v1.19.35.gz -o /tmp/mihomo.gz \
      && gzip -dc /tmp/mihomo.gz > ./mihomo && chmod +x ./mihomo
  fi
  sed "s/__UUID__/$UUID/g" mihomo-relay.yaml > /tmp/mihomo-relay.yaml
  ./mihomo -f /tmp/mihomo-relay.yaml &
fi
exec node server.js
