#!/bin/bash

set -xue

# get path to dir linux
script=$0
if ! (echo $0 | grep -q '/linux') then
    # maybe the command is "sh .../linux/build.sh"
    script=$1
fi
LINUXPATH=$(cd `dirname $script`; pwd)

npge_src=$LINUXPATH/../

$npge_src/src/init_lua-npge.sh

BUILD_GUI=${BUILD_GUI:-1}

mkdir -p npge-build-linux
cd npge-build-linux

# don't build static binary (due to error with modern glibc): -DNPGE_STATIC_LINUX:BOOL=1

cmake -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_GUI=$BUILD_GUI \
    -DBLAST_PLUS=1 -DNPGE_LUA_CMD=luajit $npge_src
make VERBOSE=1

