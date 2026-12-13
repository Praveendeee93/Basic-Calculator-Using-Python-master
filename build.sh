#!/bin/bash

set -e

IMAGE_NAME="basic-calculator"
CONTAINER_NAME="basic-calculator"
PORT="8501"

echo "===== Starting Docker Deployment ====="

# Remove the old container if it exists
if docker ps -aq -f name="^${CONTAINER_NAME}$" | grep -q .; then
    echo "Stopping and removing old container..."
    docker rm -f "${CONTAINER_NAME}"
fi

# Build Docker image
echo "Building Docker image..."
docker build -t "${IMAGE_NAME}:latest" .

# Run new container
echo "Starting new container..."
docker run -d \
    --name "${CONTAINER_NAME}" \
    --restart unless-stopped \
    -p "${PORT}:8501" \
    "${IMAGE_NAME}:latest"

echo "===== Deployment Successful ====="

# Display running container
docker ps --filter "name=${CONTAINER_NAME}"
