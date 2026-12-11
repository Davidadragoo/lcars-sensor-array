#!/usr/bin/env bash
# Sensor Array Core start script: reads add-on options, rebuilds the app only
# when a browser-side key changed, then runs God's Eye View behind nginx.
set -euo pipefail

APP=${APP_DIR:-/app}
OPTIONS=${OPTIONS_FILE:-/data/options.json}
DATA=${DATA_DIR:-/data}
log() { echo "[sensor-array] $*"; }
opt() { jq -r --arg k "$1" '.[$k] // empty' "$OPTIONS" 2>/dev/null || true; }

# Server-side keys: read by the running server, take effect on restart.
export AISSTREAM_API_KEY="$(opt aisstream_api_key)"
export FIRMS_MAP_KEY="$(opt firms_map_key)"
AIS_URL="$(opt ais_stream_url)"
[ -n "$AIS_URL" ] && export AISSTREAM_URL="$AIS_URL"
AIS_BOXES="$(opt ais_bounding_boxes)"
if [ -n "$AIS_BOXES" ]; then
  if echo "$AIS_BOXES" | jq -e 'type == "array" and length > 0' >/dev/null 2>&1; then
    export AISSTREAM_BOUNDING_BOXES="$AIS_BOXES"
  else
    log "Ship watch area is not valid JSON boxes; ignoring it"
  fi
fi
export TOMTOM_API_KEY="$(opt tomtom_api_key)"
export OPENSKY_CLIENT_ID="$(opt opensky_client_id)"
export OPENSKY_CLIENT_SECRET="$(opt opensky_client_secret)"
if [ -z "$OPENSKY_CLIENT_ID" ]; then export OPENSKY_AUTH_MODE=anon; fi
MEM_MB="$(opt node_memory_mb)"; MEM_MB=${MEM_MB:-1024}

# Persist caches (map data, satellite elements) and logs across restarts.
mkdir -p "$DATA/gev-cache" "$DATA/gev-logs"
ln -sfn "$DATA/gev-cache" "$APP/.gev-cache"
ln -sfn "$DATA/gev-logs" "$APP/.gev-logs"

# Browser-side keys are compiled into the app bundle, so a change needs a
# rebuild. The image ships a keyless build; keyed builds are cached in /data.
CESIUM_ION_TOKEN="$(opt cesium_ion_token)"
DIST="$APP/dist"
if [ -n "$CESIUM_ION_TOKEN" ]; then
  FP="$(printf '%s|%s' "$(cat "$APP/.gev-ref")" "$CESIUM_ION_TOKEN" | sha256sum | cut -c1-16)"
  DIST="$DATA/dist-$FP"
  if [ ! -f "$DIST/index.html" ]; then
    log "Browser key changed: rebuilding the app (several minutes on a Pi)..."
    rm -rf "$DATA"/dist-* 2>/dev/null || true
    ( cd "$APP" && CESIUM_ION_TOKEN="$CESIUM_ION_TOKEN" NODE_OPTIONS=--max-old-space-size=3072 \
        npx vite build --outDir "$DIST.tmp" --emptyOutDir >"$DATA/gev-logs/build.log" 2>&1 ) \
      || { log "Rebuild failed; see gev-logs/build.log. Starting the keyless build."; rm -rf "$DIST.tmp"; DIST="$APP/dist"; }
    [ -d "$DIST.tmp" ] && mv "$DIST.tmp" "$DIST"
  fi
fi
log "Serving $( [ "$DIST" = "$APP/dist" ] && echo keyless || echo keyed ) build, Node heap cap ${MEM_MB} MB"
if [ -n "${AISSTREAM_API_KEY}" ]; then
  log "Ships: feed ${AISSTREAM_URL:-wss://stream.aisstream.io/v0/stream}, area ${AISSTREAM_BOUNDING_BOXES:-whole world}"
fi

cd "$APP"
NODE_OPTIONS="--max-old-space-size=$MEM_MB" npx vite preview \
  --host 127.0.0.1 --port 4173 --strictPort --outDir "$DIST" &
NODE_PID=$!

for _ in $(seq 1 60); do
  curl -fs -o /dev/null http://127.0.0.1:4173/ && break
  kill -0 "$NODE_PID" 2>/dev/null || { log "God's Eye View exited during startup"; exit 1; }
  sleep 1
done
log "God's Eye View up; starting the Ingress proxy on 8099"

nginx -c "${NGINX_CONF:-/etc/sensor-array/nginx.conf}" -g 'daemon off;' &
NGINX_PID=$!

trap 'kill "$NODE_PID" "$NGINX_PID" 2>/dev/null || true' TERM INT
# If either process stops, stop the add-on so the Supervisor shows it.
wait -n "$NODE_PID" "$NGINX_PID"
STATUS=$?
log "A process exited (status $STATUS); shutting down"
kill "$NODE_PID" "$NGINX_PID" 2>/dev/null || true
exit "$STATUS"
