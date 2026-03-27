#!/bin/bash
set -e

COMPILER=${1:-gcc}
BUILD_TYPE=${2:-Debug}

if [ "$COMPILER" = "gcc" ]; then
  CC=gcc
  CXX=g++
elif [ "$COMPILER" = "clang" ]; then
  CC=clang
  CXX=clang++
else
  echo "Usage: $0 [gcc|clang] [Debug|Release]"
  exit 1
fi

if [ "$BUILD_TYPE" != "Debug" ] && [ "$BUILD_TYPE" != "Release" ]; then
  echo "Usage: $0 [gcc|clang] [Debug|Release]"
  exit 1
fi

THIRD_PARTY_BUILD_DIR="build/third_party/${COMPILER}/${BUILD_TYPE}"
THIRD_PARTY_INSTALL_DIR="$(pwd)/${THIRD_PARTY_BUILD_DIR}/install"

cmake -S third_party -B "${THIRD_PARTY_BUILD_DIR}" -G Ninja \
  -DCMAKE_C_COMPILER="${CC}" \
  -DCMAKE_CXX_COMPILER="${CXX}" \
  -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
  -DCMAKE_INSTALL_PREFIX="${THIRD_PARTY_INSTALL_DIR}"

cmake --build "${THIRD_PARTY_BUILD_DIR}" --target install

echo "Third-party dependencies installed to ${THIRD_PARTY_INSTALL_DIR}"
