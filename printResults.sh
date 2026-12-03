#!/bin/bash

set -xe

VERSIONS=${VERSIONS:-"18.04 20.04 22.04 24.04 25.04"}

for version in $VERSIONS
do
  echo $version
  docker logs -n 1 run-ubuntu-$version
  docker run -v run-ubuntu-$version:/opt/pharo/run:ro --rm -w /opt/pharo/run test/ubuntu:$version bash -c "grep -R '\(<fail\)\|\(<error\)' *.xml"
done
