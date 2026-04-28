
# LM Studio Container

This script launches an LM Studio container with GPU support and X11 display forwarding.

## What it does

- Runs a Podman container with LM Studio pre-installed
- Enables GPU access (NVIDIA) to the container
- Forwards the X11 display to run the GUI on the host
- Mounts local storage for LM Studio models at `~/.cache/lm-studio`
- Configures D-Bus for system integration
- Mounts `/dev/fuse` for potential filesystem operations

## Why?

On one of my machines, due to the fact that it is running an older kernel version that 
isn't supported by LM Studio, I needed a way to get it to run without any issues for me.
Running LM Studio however in a containerized environment making use of my gpu seemed to
be the most logical path besides updating my system and this way all my system data is
even more portable if I change the location of where the server data should be located.

## Usage

Run the build script to build the container locally based on the ubi10 latest image.
(Can be changed to any container version of redhat or fedora)

```bash
./build_lmstudio.sh
```

Then run:

```bash
./run_lmstudio.sh
```

There is a podman-compose.yml that I haven't been able to get just right but it's pretty much
what the run script does.

## Requirements

- Podman installed
- NVIDIA GPU with container support
- X11 display environment (Linux desktop)
- LM Studio container image: `lmstudio-ubi10:latest`
