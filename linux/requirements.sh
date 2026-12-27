#!/bin/bash

set -xue

./src/init_lua-npge.sh

BUILD_GUI=${BUILD_GUI:-1}

sudo apt-get update

QT4_PACKAGE=""
if [ "$BUILD_GUI" != "0" ] ; then
    QT4_PACKAGE="libqt4-dev"
fi

sudo apt-get --yes install \
    g++ make cmake \
    $QT4_PACKAGE \
    libz-dev \
    libboost-iostreams-dev \
    libboost-date-time-dev \
    libboost-program-options-dev \
    libboost-filesystem-dev \
    libboost-system-dev \
    libboost-thread-dev \
    luajit libluabind-dev \
    libreadline-dev libncurses5-dev \
    pandoc \
    upx-ucl tar coreutils binutils

