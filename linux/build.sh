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

STATIC_OPT=-DNPGE_STATIC_LINUX:BOOL=1
if [[ $BUILD_GUI = 1 ]] ; then
    # in Debian Qt library has no static libraries
    STATIC_OPT=
fi

cmake $STATIC_OPT -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_GUI=$BUILD_GUI \
    -DBLAST_PLUS=1 -DNPGE_LUA_CMD=luajit $npge_src
make VERBOSE=1

