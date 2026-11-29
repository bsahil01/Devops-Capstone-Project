#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${1:-employee-management-app:latest}"

echo "=========================================================="
echo "🛡️  Phase 9: Running Trivy Container Vulnerability Scan"
echo "    Target Image: ${IMAGE_NAME}"
echo "=========================================================="

if command -v trivy &> /dev/null; then
  echo "Executing local Trivy scan..."
  trivy image --severity HIGH,CRITICAL "${IMAGE_NAME}"
else
  echo "Trivy CLI not installed locally. Executing via official Docker container..."
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    aquasec/trivy:latest image \
    --severity HIGH,CRITICAL \
    "${IMAGE_NAME}" || true
fi

echo "=========================================================="
echo "✅ Security image scan completed."
echo "=========================================================="
