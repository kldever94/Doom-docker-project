FROM debian:stable-slim

# Install chocolate-doom
RUN apt-get update && \
    apt-get install -y chocolate-doom && \
    rm -rf /var/lib/apt/lists/*

# Create a working directory for the game files
WORKDIR /doom

# Copy the WAD file into the image
COPY DOOM1.WAD /doom/DOOM1.WAD

# Make a runtime dir so SDL/doom stop complaining
ENV XDG_RUNTIME_DIR=/tmp/runtime
RUN mkdir -p /tmp/runtime

# Run chocolate-doom with our WAD and no sound (to avoid ALSA errors)
ENTRYPOINT ["/usr/games/chocolate-doom", "-iwad", "/doom/DOOM1.WAD", "-nosound"]