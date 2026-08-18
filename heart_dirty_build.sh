#!/bin/bash

# Original script by Nvertigo https://github.com/nvertigo/local_manifest

# we want all compiler messages in English
export LANGUAGE=C

# set up the environment (variables and functions)
source build/envsetup.sh
breakfast lineage_heart-cp2a-userdebug

# clean build
# make clean

# dirty build
make installclean

# fire up the building process and also log stdout
# and stderrout
brunch lineage_heart-cp2a-userdebug 2>&1 | tee heart_make.log
