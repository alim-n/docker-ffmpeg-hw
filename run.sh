#!/bin/sh
docker run --rm -it \
  --device /dev/dri:/dev/dri \
  --group-add $(getent group render | cut -d: -f3) \
  -v "$PWD:/media" \
  -w "/media" \
  ghcr.io/alim-n/docker-ffmpeg-hw:latest
