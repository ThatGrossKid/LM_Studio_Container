#!/bin/bash
mkdir -p ${HOME}/ContainerFiles/storage/lmstudio-models/
podman build -t lmstudio-ubi10:latest -f Containerfile .