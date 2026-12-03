#!/bin/bash

set -xe

VM_URL=$1
IMAGE_URL=$2

cd run
rm -rf *

wget $VM_URL -O vm.zip
unzip vm.zip
wget $IMAGE_URL -O image.zip
unzip image.zip

mv $(ls Pharo*.image) Pharo.image
mv $(ls Pharo*.changes) Pharo.changes

./pharo Pharo.image test --junit-xml-output ".*"
