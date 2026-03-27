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

./build-third-party.sh "$COMPILER" Debug

THIRD_PARTY_INSTALL_DIR="$(pwd)/build/third_party/${COMPILER}/Debug/install"

cmake -S . -B build/Debug -G Ninja -DCMAKE_CXX_COMPILER=$CXX -DCMAKE_BUILD_TYPE=Debug -DTHIRD_PARTY_INSTALL_DIR="${THIRD_PARTY_INSTALL_DIR}"
cmake --build build/Debug --target generate_protos

echo "Generated protobuf sources in ./build/Debug/generated/proto"
