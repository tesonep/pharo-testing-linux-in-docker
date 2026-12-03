#!/bin/bash

set -xe

TARGETS=${TARGETS:-"ubuntu:18.04 ubuntu:20.04 ubuntu:22.04 ubuntu:24.04 ubuntu:25.04 debian:11 debian:12 debian:13 fedora:43 fedora:44 fedora:45 arch:latest"}
PLATFORM=${PLATFORM:-"linux/amd64"}

for target in $TARGETS
do
  distro=${target%%:*}
  version=${target#*:}
  dockerfile=Dockerfile-$(echo ${distro:0:1} | tr a-z A-Z)${distro:1}
  docker build --platform $PLATFORM -f $dockerfile . --build-arg ${distro}Version=$version -t test/$distro:$version
done
