#!/bin/bash
set -e

BUILD_DIR="build/Debug"

if [ CMakeLists.txt -nt "$BUILD_DIR/CMakeCache.txt" ] 2>/dev/null || [ ! -f "$BUILD_DIR/test_math" ]; then
  echo "Build is outdated or missing, building..."
  ./build-debug.sh
fi

ctest --test-dir "$BUILD_DIR" --output-on-failure
