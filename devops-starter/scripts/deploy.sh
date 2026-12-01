#!/usr/bin/env bash
set -euo pipefail

IMAGE="devops-starter:latest"

echo "Building image..."
docker build -t "$IMAGE" .

echo "Stopping old container (if any)..."
docker rm -f devops-starter 2>/dev/null || true

echo "Starting new container..."
docker run -d --name devops-starter -p 5000:5000 "$IMAGE"

echo "Done. Visit http://localhost:5000"
