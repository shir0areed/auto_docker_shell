#!/bin/bash

BASE_DIR=$(cd "$(dirname "$0")"; pwd)

CONTAINER_NAME="auto_docker_shell_container"
IMAGE_NAME="auto_docker_shell_image"

if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Initializing Linux environment..."

    docker build -t "$IMAGE_NAME" "$BASE_DIR" >/dev/null

    docker run -d --init --rm \
        --name "$CONTAINER_NAME" \
        -v "$HOME:/mnt/host_root$HOME" \
        "$IMAGE_NAME" tail -f /dev/null >/dev/null
fi

