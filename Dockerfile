# Glama introspection image. The gateway is an HTTP MCP server that wraps the
# Aside browser's `aside mcp`. Here a stand-in for `aside` (glama/fake_aside.py) is used
# and the HTTP endpoint is bridged to stdio with mcp-proxy, so tools/list works offline.
FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir mcp-proxy==0.15.2
COPY gateway.py ./
COPY glama ./glama
RUN chmod +x glama/fake_aside.py glama/entrypoint.sh && cp glama/config.json config.json && cp glama/tokens.json tokens.json
ENTRYPOINT ["glama/entrypoint.sh"]
