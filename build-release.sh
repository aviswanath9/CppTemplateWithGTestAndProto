#!/bin/bash
set -e

COMPILER=${1:-gcc}
if [ "$COMPILER" = "gcc" ]; then
  CC=gcc
  CXX=g++
elif [ "$COMPILER" = "clang" ]; then
  CC=clang
  CXX=clang++
else
  echo "Usage: $0 [gcc|clang]"
  exit 1
fi

./build-third-party.sh "$COMPILER" Release

THIRD_PARTY_INSTALL_DIR="$(pwd)/build/third_party/${COMPILER}/Release/install"

cmake -S . -B build/Release -G Ninja -DCMAKE_CXX_COMPILER=$CXX -DCMAKE_BUILD_TYPE=Release -DTHIRD_PARTY_INSTALL_DIR="${THIRD_PARTY_INSTALL_DIR}"
cmake --build build/Release

echo "Release build completed with $COMPILER: ./build/Release/myapp"
