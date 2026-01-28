# docker-ffmpeg-hw

Ubuntu-based Docker image with FFmpeg and VA-API hardware acceleration libraries, plus a helper script to run the container with `/dev/dri` passthrough.

## Contents

- `Dockerfile` builds an Ubuntu 25.10 image with FFmpeg, VA-API drivers, and Intel media runtime packages (works with Intel and AMD GPUs via VA-API).
- `run.sh` starts the container with `/dev/dri` device access and mounts the current directory at `/media`.

## Build

```bash
docker build -t ghcr.io/alim-n/docker-ffmpeg-hw:latest .
```

## Run (with VA-API passthrough)

```bash
./run.sh
```

This script:
- passes `/dev/dri` into the container
- adds the host `render` group to the container
- mounts the current directory to `/media`
- sets the working directory to `/media`

## Example usage

Check hardware acceleration availability:

```bash
vainfo
```

Transcode with VA-API (example):

```bash
ffmpeg -hwaccel vaapi -vaapi_device /dev/dri/renderD128 \
  -i input.mp4 -vf 'format=nv12,hwupload' -c:v h264_vaapi output.mp4
```

## Notes

- The container relies on the host's GPU/driver stack via `/dev/dri` (supports Intel and AMD GPUs via VA-API).
- If the `render` group is missing on your host, remove the `--group-add` line in `run.sh` or adjust it for your system.
