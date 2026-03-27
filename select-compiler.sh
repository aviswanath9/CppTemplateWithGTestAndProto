#!/bin/bash
set -e

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 gcc|clang"
  exit 1
fi

case "$1" in
  gcc)
    CC=gcc
    CXX=g++
    ;;
  clang)
    CC=clang
    CXX=clang++
    ;;
  *)
    echo "Invalid compiler: $1"
    echo "Supported: gcc, clang"
    exit 2
    ;;
esac

./build-third-party.sh "$1" Debug

THIRD_PARTY_INSTALL_DIR="$(pwd)/build/third_party/$1/Debug/install"

cmake -S . -B build/Debug -G Ninja -DCMAKE_CXX_COMPILER=$CXX -DCMAKE_BUILD_TYPE=Debug -DTHIRD_PARTY_INSTALL_DIR="${THIRD_PARTY_INSTALL_DIR}"
cmake --build build/Debug

echo "Built with $1 in Debug mode at build/Debug/myapp"
