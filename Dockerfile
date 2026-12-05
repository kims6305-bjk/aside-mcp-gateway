# Glama introspection image. The gateway is an HTTP MCP server that wraps the
# Aside browser's `aside mcp`. A stand-in for `aside` (glama/fake_aside) is used and the
# HTTP endpoint is bridged to stdio with mcp-proxy, so tools/list works offline.
FROM python:3.12-slim
WORKDIR /app
RUN pip install --no-cache-dir mcp-proxy==0.15.2
COPY gateway.py ./
COPY glama ./glama
RUN chmod +x glama/fake_aside glama/fake_aside.py glama/entrypoint.sh
ENTRYPOINT ["glama/entrypoint.sh"]
