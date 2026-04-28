#!/bin/bash

podman run --rm  -it  \
        --network host \
        --env DISPLAY=$DISPLAY \
        --env XAUTHORITY=/tmp/.Xauthority \
        --volume /tmp/.X11-unix:/tmp/.X11-unix:ro \
        --volume $HOME/.Xauthority:/tmp/.Xauthority:ro \
        --volume /run/dbus:/run/dbus:ro \
        --volume /run/dbus/system_bus_socket:/run/dbus/system_bus_socket \
        --device nvidia.com/gpu=all \
        --security-opt label=disable \
        --security-opt seccomp=unconfined \
        -v ${HOME}/ContainerFiles/storage/lmstudio-models:/root/.cache/lm-studio \
        --device /dev/fuse \
        --cap-add SYS_ADMIN \
        lmstudio-ubi10:latest 