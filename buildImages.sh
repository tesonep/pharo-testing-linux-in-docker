#!/bin/bash

set -xe

VERSIONS=${VERSIONS:-"18.04 20.04 22.04 24.04 25.04"}

for version in $VERSIONS
do
  docker build -f Dockerfile-Ubuntu . --build-arg ubuntuVersion=$version -t test/ubuntu:$version
done

