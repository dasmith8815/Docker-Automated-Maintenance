
#!/bin/bash
# Docker Automated Maintenance Script
# Author: David Smith
# Description: Remove unused Docker images and build cache.
# Default retention: 30 days

set -euo pipefail

RETENTION_DAYS="${RETENTION_DAYS:-30}"
RETENTION_HOURS=$((RETENTION_DAYS * 24))

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

echo "========================================"
echo "Docker Maintenance: $(date)"
echo "Retention: ${RETENTION_DAYS} days"
echo "========================================"

if ! command -v docker &>/dev/null; then
    echo "ERROR: Docker is not installed."
    exit 1
fi

if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker daemon is unavailable."
    exit 1
fi

echo "Storage before cleanup:"
docker system df

echo "Removing unused Docker images..."
docker image prune -a -f \
    --filter "until=${RETENTION_HOURS}h"

echo "Removing unused build cache..."
docker builder prune -a -f \
    --filter "until=${RETENTION_HOURS}h"

echo "Storage after cleanup:"
docker system df

echo "========================================"
echo "Maintenance completed: $(date)"
echo "========================================"
