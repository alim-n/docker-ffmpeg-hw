FROM ubuntu:25.10
RUN apt-get update && apt-get install -y --no-install-recommends \
    mesa-va-drivers ffmpeg libva2 vainfo intel-media-va-driver libvpl2 \
    && rm -rf /var/lib/apt/lists/*
