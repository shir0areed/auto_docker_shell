FROM ubuntu

RUN apt update && apt install -y \
    python3 \
    python3-venv

