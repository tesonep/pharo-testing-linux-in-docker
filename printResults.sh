#!/bin/bash

set -xe

TARGETS=${TARGETS:-"ubuntu:18.04 ubuntu:20.04 ubuntu:22.04 ubuntu:24.04 ubuntu:25.04 debian:11 debian:12 debian:13 fedora:43 fedora:44 fedora:45 arch:latest"}
PLATFORM=${PLATFORM:-"linux/amd64"}

for target in $TARGETS
do
  distro=${target%%:*}
  version=${target#*:}
  echo $target
  docker logs -n 1 run-$distro-$version
  docker run --platform $PLATFORM -v run-$distro-$version:/opt/pharo/run:ro --rm -w /opt/pharo/run test/$distro:$version bash -c "grep -R '\(<fail\)\|\(<error\)' *.xml"
done
