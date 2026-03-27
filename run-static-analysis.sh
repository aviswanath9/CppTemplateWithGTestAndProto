#!/bin/bash
set -e

LOG_FILE="staticAnalysis.log"
TMP_LOG=$(mktemp)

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

cmake -S . -B build/Debug -G Ninja -DCMAKE_CXX_COMPILER=$CXX -DCMAKE_BUILD_TYPE=Debug -DENABLE_CLANG_TIDY=ON -DTHIRD_PARTY_INSTALL_DIR="${THIRD_PARTY_INSTALL_DIR}"
cmake --build build/Debug --target clean
BUILD_STATUS=0
cmake --build build/Debug --verbose >"$TMP_LOG" 2>&1 || BUILD_STATUS=$?

grep -E ':[0-9]+:[0-9]+: (warning|error|note):' "$TMP_LOG" >"$LOG_FILE" || true
rm -f "$TMP_LOG"

if [ -s "$LOG_FILE" ]; then
  echo "Static analysis completed with $COMPILER. Problems written to $LOG_FILE"
else
  echo "Static analysis completed with $COMPILER. No problems found."
fi

exit $BUILD_STATUS
