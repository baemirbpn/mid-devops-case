\
#!/usr/bin/env bash
set -euo pipefail

SCENARIO_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKDIR="/root/workshop/compose-jenkins"
mkdir -p "$WORKDIR"
# Copy assets
cp -r "$SCENARIO_DIR/assets/project" "$WORKDIR/" 2>/dev/null || true
cp -r "$SCENARIO_DIR/assets/jenkins" "$WORKDIR/" 2>/dev/null || true

# Basic tools
export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null
apt-get install -y jq curl unzip ca-certificates gnupg lsb-release docker-compose-plugin >/dev/null

# Local Docker registry
if ! docker ps --format '{{.Names}}' | grep -q '^registry$'; then
  docker run -d --restart always -p 5000:5000 --name registry registry:2 >/dev/null
fi

# Build Jenkins custom image (with required plugins + docker cli)
cd "$WORKDIR/jenkins"
docker build -t jenkins-custom:lts . >/dev/null

# Run Jenkins (root user to access docker.sock)
if ! docker ps --format '{{.Names}}' | grep -q '^jenkins$'; then
  docker run -d --restart always --name jenkins \
    -p 8080:8080 \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v "$WORKDIR/project":/workspace \
    -e CASC_JENKINS_CONFIG=/usr/share/jenkins/ref/casc.yaml \
    -u 0 \
    jenkins-custom:lts >/dev/null
fi

echo "Environment ready: Jenkins (8080) and Registry (5000) running."
