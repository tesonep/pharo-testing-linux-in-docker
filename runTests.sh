#!/bin/bash

set -xe

VM_URL=${1:-https://files.pharo.org/vm/pharo-spur64-headless/Linux-x86_64/latest12.zip}
IMAGE_URL=${2:-https://files.pharo.org/image/140/latest-64.zip}

VERSIONS=${VERSIONS:-"18.04 20.04 22.04 24.04 25.04"}

for version in $VERSIONS
do
    docker rm -f run-ubuntu-$version
    docker run -d \
         --name run$version \
         -v run-ubuntu-$version:/opt/pharo/run test/ubuntu:$version \
         ./script.sh $VM_URL $IMAGE_URL
done

