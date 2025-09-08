\
#!/usr/bin/env bash
set -euo pipefail

SCENARIO_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKDIR="/root/workshop/consul"
mkdir -p "$WORKDIR"
cp -r "$SCENARIO_DIR/assets/hello" "$WORKDIR/" 2>/dev/null || true

export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null
apt-get install -y jq curl dnsutils >/dev/null

# Consul dev server
if ! docker ps --format '{{.Names}}' | grep -q '^consul$'; then
  docker run -d --name consul \
    -p 8500:8500 -p 8600:8600/udp \
    hashicorp/consul:1.17 \
    agent -dev -client=0.0.0.0 >/dev/null
fi

# Registrator
if ! docker ps --format '{{.Names}}' | grep -q '^registrator$'; then
  docker run -d --name registrator --net=host \
    -v /var/run/docker.sock:/tmp/docker.sock \
    gliderlabs/registrator:latest \
    consul://127.0.0.1:8500 >/dev/null
fi

# Hello Flask service
cd "$WORKDIR/hello"
docker build -t hello-flask:latest . >/dev/null
if ! docker ps --format '{{.Names}}' | grep -q '^hello$'; then
  docker run -d --name hello -p 8086:8080 \
    -e SERVICE_8080_NAME=hello \
    -e SERVICE_8080_CHECK_HTTP=/health \
    -e SERVICE_8080_CHECK_INTERVAL=5s \
    hello-flask:latest >/dev/null
fi

# Time echo (extra service)
if ! docker ps --format '{{.Names}}' | grep -q '^time$'; then
  docker run -d --name time -p 8087:5678 \
    -e SERVICE_5678_NAME=time \
    -e SERVICE_5678_CHECK_HTTP=/ \
    -e SERVICE_5678_CHECK_INTERVAL=5s \
    hashicorp/http-echo:0.2.3 -text="time: $(date +%s)" >/dev/null
fi

echo "Consul + Registrator + example services are up."
