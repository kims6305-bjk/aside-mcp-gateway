#!/bin/sh
# Start the gateway in the background, wait for /healthz, then expose it over stdio.
python /app/gateway.py >&2 &
for i in $(seq 1 50); do python -c "import urllib.request;urllib.request.urlopen('http://127.0.0.1:11441/healthz')" 2>/dev/null && break; sleep 0.2; done
exec mcp-proxy --transport streamablehttp -H Authorization "Bearer glama-introspection" http://127.0.0.1:11441/mcp
