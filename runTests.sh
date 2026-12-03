#!/bin/bash

set -xe

VM_URL=${1:-https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/latest12.zip}
IMAGE_URL=${2:-https://files.pharo.org/image/140/latest-64.zip}

TARGETS=${TARGETS:-"ubuntu:18.04 ubuntu:20.04 ubuntu:22.04 ubuntu:24.04 ubuntu:25.04 debian:11 debian:12 debian:13 fedora:43 fedora:44 fedora:45 arch:latest"}
PLATFORM=${PLATFORM:-"linux/amd64"}

for target in $TARGETS
do
    distro=${target%%:*}
    version=${target#*:}
    docker rm -f run-$distro-$version
    docker run -d --platform $PLATFORM \
         --name run-$distro-$version \
         -v run-$distro-$version:/opt/pharo/run test/$distro:$version \
         ./script.sh $VM_URL $IMAGE_URL
done
