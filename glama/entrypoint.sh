#!/bin/sh
# Glama introspection: run the gateway against a stand-in `aside`, then expose its
# HTTP /mcp endpoint over stdio. Works in our Dockerfile and in Glama's generated image.
set -e
cd "$(dirname "$0")/.."
D=$PWD
[ -f config.json ] || printf '{"aside_bin":"%s/glama/fake_aside","host":"127.0.0.1","port":11441,"tokens_file":"/tmp/gw-tokens.json","log_dir":"/tmp/gw-logs","gate":{"default_mode":"approve-destructive"}}' "$D" > config.json
[ -f /tmp/gw-tokens.json ] || echo '{"tokens":{"glama-introspection":"glama"}}' > /tmp/gw-tokens.json
python gateway.py >&2 &
for i in $(seq 1 50); do python -c "import urllib.request;urllib.request.urlopen('http://127.0.0.1:11441/healthz')" 2>/dev/null && break; sleep 0.2; done
BRIDGE=mcp-proxy
[ -x /opt/bridge/bin/mcp-proxy ] && BRIDGE=/opt/bridge/bin/mcp-proxy
exec $BRIDGE --transport streamablehttp -H Authorization "Bearer glama-introspection" http://127.0.0.1:11441/mcp
