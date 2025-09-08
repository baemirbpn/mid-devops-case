\
#!/usr/bin/env bash
set -euo pipefail

SCENARIO_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKDIR="/root/workshop/terraform-docker"
mkdir -p "$WORKDIR"
cp -r "$SCENARIO_DIR/assets/terraform/"* "$WORKDIR/" 2>/dev/null || true

export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null
apt-get install -y curl unzip jq docker-compose-plugin >/dev/null

# Install Terraform (static binary)
TF_VERSION="1.7.5"
cd /tmp
curl -fsSLO "https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip"
unzip -o "terraform_${TF_VERSION}_linux_amd64.zip" -d /usr/local/bin >/dev/null
chmod +x /usr/local/bin/terraform

echo "Terraform $(terraform version | head -n1) yüklendi."
