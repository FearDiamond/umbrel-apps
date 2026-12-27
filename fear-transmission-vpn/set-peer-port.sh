#!/bin/sh
# Gluetun runs this with the port Proton forwarded, so Transmission can listen on it.
# Runs in the background because Transmission starts after the VPN is up.
port="$1"
url="http://127.0.0.1:9091/transmission/rpc"
body="{\"method\":\"session-set\",\"arguments\":{\"peer-port\":${port},\"peer-port-random-on-start\":false,\"port-forwarding-enabled\":false}}"

(
  tries=0
  while [ "$tries" -lt 60 ]; do
    id=$(wget -S -q -O /dev/null "$url" 2>&1 | sed -n 's/^ *X-Transmission-Session-Id: *//Ip' | tr -d '\r' | head -n 1)
    if [ -n "$id" ] && wget -q -O - --header "X-Transmission-Session-Id: $id" --post-data "$body" "$url" | grep -q success; then
      echo "Transmission now listens on forwarded port $port"
      exit 0
    fi
    tries=$((tries + 1))
    sleep 5
  done
  echo "Could not give Transmission the forwarded port $port"
) &
