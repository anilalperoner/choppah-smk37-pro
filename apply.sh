#!/bin/sh
# Builds the CHOPPAH SMK-37 Pro beta source tree from the upstream projects plus these patches.
set -e
git clone https://github.com/profikid/fm1-break-choppah choppah-smk37 && cd choppah-smk37
git checkout -b smk37 8068c7a8630920c73b1bc59d65327cbf3854d8ed
git submodule update --init --recursive
(cd base/bsp && git checkout -b smk37 18eadad && git am ../../../patches/felucca-bsp/*.patch)
(cd base && git checkout -b smk37 c8e0599 && git am --exclude=bsp ../../patches/fm1-base/*.patch)
git am --exclude=base ../patches/choppah/*.patch
echo "done: BOARD=smk37 ./build.sh"
