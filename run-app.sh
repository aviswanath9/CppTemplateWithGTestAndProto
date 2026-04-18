#!/bin/bash
set -e

COMPILER=${1:-gcc}
CONFIG=${2:-Debug}

if [ "$COMPILER" != "gcc" ] && [ "$COMPILER" != "clang" ]; then
  echo "Usage: $0 [gcc|clang] [Debug|Release] [-- app-args...]"
  exit 1
fi

if [ "$CONFIG" != "Debug" ] && [ "$CONFIG" != "Release" ]; then
  echo "Usage: $0 [gcc|clang] [Debug|Release] [-- app-args...]"
  exit 1
fi

shift $(( $# > 0 ? 1 : 0 ))
shift $(( $# > 0 ? 1 : 0 ))

if [ "${1:-}" = "--" ]; then
  shift
fi

BUILD_DIR="build/${CONFIG}"
APP_PATH="${BUILD_DIR}/myapp"

needs_build=false

if [ ! -f "$APP_PATH" ] || [ ! -f "${BUILD_DIR}/CMakeCache.txt" ]; then
  needs_build=true
elif [ CMakeLists.txt -nt "${BUILD_DIR}/CMakeCache.txt" ] || [ VERSION -nt "$APP_PATH" ]; then
  needs_build=true
elif find src lib proto tests -type f -newer "$APP_PATH" | grep -q .; then
  needs_build=true
fi

if [ "$needs_build" = true ]; then
  echo "App build is missing or outdated, rebuilding ${CONFIG} with ${COMPILER}..."
  if [ "$CONFIG" = "Debug" ]; then
    ./build-debug.sh "$COMPILER"
  else
    ./build-release.sh "$COMPILER"
  fi
fi

exec "$APP_PATH" "$@"
