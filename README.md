# Doom Docker Project

This project runs Freedoom (a free Doom-compatible game) inside a Docker container
using the `chocolate-doom` engine.

## How to build

```bash
docker build -t doom-docker .

## How to run

docker run --rm -it doom-docker