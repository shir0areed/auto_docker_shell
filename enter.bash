#!/bin/bash

BASE_DIR=$(cd "$(dirname "$0")"; pwd)
CONTAINER_NAME="auto_docker_shell_container"
HOST_PWD="/mnt/host_root$(pwd)"

flock "$BASE_DIR/.container.lock" bash "$BASE_DIR/init.bash" || exit 1

if docker exec "$CONTAINER_NAME" [ -d "$HOST_PWD" ] 2>/dev/null; then
    exec docker exec -it -w "$HOST_PWD" "$CONTAINER_NAME" /bin/bash
else
    exec docker exec -it "$CONTAINER_NAME" /bin/bash
fi

