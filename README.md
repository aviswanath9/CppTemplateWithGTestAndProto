# CppTemplateWithGTestAndProto

This is a standalone C++17 CMake project that uses Git submodules for
GoogleTest, Protobuf, and Abseil.

The project does not depend on a system-installed `protoc` or Protobuf package.
The Protobuf compiler and libraries are built from `third_party/` as part of
the normal project build.

## Clone

Clone with submodules:

```bash
git clone --recursive <repo-url>
```

If you already cloned the repository without submodules:

```bash
git submodule update --init --recursive
```

## Build Essentials

Install these tools on your machine:

- `cmake` 3.16 or newer
- a C++17-capable compiler:
  - `gcc` and `g++`, or
  - `clang` and `clang++`
- `ninja`
- `make`
- `gdb`
- `clang-format`
- `clang-tidy`
- `git`

On Ubuntu or Debian:

```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build gdb clang-format clang-tidy git
```

## Recommended VS Code Extensions

- `ms-vscode.cpptools`
- `ms-vscode.cmake-tools`
- `twxs.cmake`

## Building

Third-party dependencies are cached separately under `build/third_party/<compiler>/<config>/`
so cleaning the app build does not force a full dependency rebuild.

Build or refresh third-party dependencies only:

```bash
./build-third-party.sh gcc Debug
```

Debug build with GCC:

```bash
./build-debug.sh gcc
```

Debug build with Clang:

```bash
./build-debug.sh clang
```

Release build with GCC:

```bash
./build-release.sh gcc
```

Run the application with GCC debug defaults:

```bash
./run-app.sh
```

Run the release build or pass application arguments through:

```bash
./run-app.sh gcc Release -- --version
```

Generate protobuf sources only:

```bash
./generate-protos.sh gcc
```

Clean build artifacts:

```bash
./clean-build.sh
```

This removes the main project build directories and `staticAnalysis.log`, while
preserving the cached third-party build outputs.

## Static Analysis

Run static analysis with GCC:

```bash
./run-static-analysis.sh gcc
```

Run static analysis with Clang:

```bash
./run-static-analysis.sh clang
```

Problems are written to `staticAnalysis.log`.
