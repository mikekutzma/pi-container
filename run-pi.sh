#!/usr/bin/env bash

# Run pi-container with the current directory mapped and pi flags passed through
set -e

IMAGE_NAME="pi-container:latest"
CURRENT_DIR="$(pwd)"
CONTAINER_DIR="/root/$(basename "$CURRENT_DIR")"
PI_CONFIG_DIR="${HOME}/.pi"

# Ensure .pi config directory exists
mkdir -p "${PI_CONFIG_DIR}"

# Run the container interactively with:
# - Current directory mapped to ~/$(basename) in container
# - ~/.pi config directory mounted
# - Working directory set to the mapped directory
# - Remove container after exit
# - Pass all script arguments as pi flags
podman run \
    --rm \
    -it \
    -v "${CURRENT_DIR}:${CONTAINER_DIR}:Z" \
    -v "${PI_CONFIG_DIR}:/root/.pi:Z" \
    -w "${CONTAINER_DIR}" \
    "${IMAGE_NAME}" \
    "$@"
