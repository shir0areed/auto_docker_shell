#!/bin/bash

BASE_DIR=$(cd "$(dirname "$0")"; pwd)
VIRTUAL_HOME="$BASE_DIR/container_home"

CONTAINER_NAME="auto_docker_shell_container"
IMAGE_NAME="auto_docker_shell_image"

HOST_PWD=$(pwd)

if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Initializing Linux environment..."

    docker build -t "$IMAGE_NAME" "$BASE_DIR" >/dev/null

    CONTAINER_HOME=$(docker run --rm "$IMAGE_NAME" sh -c 'echo $HOME')
    CONTAINER_HOME=${CONTAINER_HOME:-/root}

    mkdir -p "$VIRTUAL_HOME"

    docker run -d --init --rm \
        --name "$CONTAINER_NAME" \
        -v "$VIRTUAL_HOME:$CONTAINER_HOME" \
        -w "$CONTAINER_HOME" \
        -v "/mnt:/mnt" \
        "$IMAGE_NAME" tail -f /dev/null >/dev/null
fi

if docker exec "$CONTAINER_NAME" [ -d "$HOST_PWD" ] 2>/dev/null; then
    exec docker exec -it -w "$HOST_PWD" "$CONTAINER_NAME" /bin/bash
else
    exec docker exec -it "$CONTAINER_NAME" /bin/bash
fi

