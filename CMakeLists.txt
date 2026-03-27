cmake_minimum_required(VERSION 3.16)

file(STRINGS "${CMAKE_SOURCE_DIR}/VERSION" PROJECT_VERSION_FROM_FILE LIMIT_COUNT 1)
string(STRIP "${PROJECT_VERSION_FROM_FILE}" PROJECT_VERSION_FROM_FILE)

if(NOT PROJECT_VERSION_FROM_FILE MATCHES "^[0-9]+\\.[0-9]+\\.[0-9]+$")
  message(FATAL_ERROR "VERSION must be in semantic version format: MAJOR.MINOR.PATCH")
endif()

project(CppTemplateWithGTestAndProto VERSION "${PROJECT_VERSION_FROM_FILE}" LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_FIND_PACKAGE_PREFER_CONFIG ON)

option(ENABLE_CLANG_TIDY "Enable clang-tidy for project targets" OFF)
set(THIRD_PARTY_INSTALL_DIR "" CACHE PATH "Path to the installed third-party dependencies")

if(ENABLE_CLANG_TIDY)
  find_program(CLANG_TIDY_EXE NAMES clang-tidy REQUIRED)
  set(PROJECT_CLANG_TIDY_COMMAND
      ${CLANG_TIDY_EXE}
      -p=${CMAKE_BINARY_DIR}
      --extra-arg=-Wno-unknown-warning-option)
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}")

if(NOT THIRD_PARTY_INSTALL_DIR)
  message(FATAL_ERROR
    "THIRD_PARTY_INSTALL_DIR is not set. Run ./build-third-party.sh first and pass "
    "-DTHIRD_PARTY_INSTALL_DIR=<path> when configuring this project.")
endif()

if(NOT EXISTS "${THIRD_PARTY_INSTALL_DIR}")
  message(FATAL_ERROR
    "THIRD_PARTY_INSTALL_DIR does not exist: ${THIRD_PARTY_INSTALL_DIR}. "
    "Run ./build-third-party.sh to populate it.")
endif()

list(PREPEND CMAKE_PREFIX_PATH "${THIRD_PARTY_INSTALL_DIR}")

find_package(absl CONFIG REQUIRED)
find_package(Protobuf CONFIG REQUIRED)
find_package(GTest CONFIG REQUIRED)

set(PROTO_SOURCE_DIR "${CMAKE_SOURCE_DIR}/proto")
set(PROTO_GENERATED_DIR "${CMAKE_BINARY_DIR}/generated/proto")

file(GLOB_RECURSE PROTO_FILES CONFIGURE_DEPENDS
  "${PROTO_SOURCE_DIR}/*.proto"
)

file(MAKE_DIRECTORY "${PROTO_GENERATED_DIR}")

set(PROTO_GENERATED_SRCS)
set(PROTO_GENERATED_HDRS)

foreach(PROTO_FILE ${PROTO_FILES})
  file(RELATIVE_PATH PROTO_RELATIVE "${PROTO_SOURCE_DIR}" "${PROTO_FILE}")
  get_filename_component(PROTO_RELATIVE_DIR "${PROTO_RELATIVE}" DIRECTORY)
  get_filename_component(PROTO_NAME_WE "${PROTO_RELATIVE}" NAME_WE)

  if(PROTO_RELATIVE_DIR)
    set(PROTO_GENERATED_SRC "${PROTO_GENERATED_DIR}/${PROTO_RELATIVE_DIR}/${PROTO_NAME_WE}.pb.cc")
    set(PROTO_GENERATED_HDR "${PROTO_GENERATED_DIR}/${PROTO_RELATIVE_DIR}/${PROTO_NAME_WE}.pb.h")
  else()
    set(PROTO_GENERATED_SRC "${PROTO_GENERATED_DIR}/${PROTO_NAME_WE}.pb.cc")
    set(PROTO_GENERATED_HDR "${PROTO_GENERATED_DIR}/${PROTO_NAME_WE}.pb.h")
  endif()

  list(APPEND PROTO_GENERATED_SRCS "${PROTO_GENERATED_SRC}")
  list(APPEND PROTO_GENERATED_HDRS "${PROTO_GENERATED_HDR}")

  add_custom_command(
    OUTPUT "${PROTO_GENERATED_SRC}" "${PROTO_GENERATED_HDR}"
    COMMAND ${CMAKE_COMMAND} -E make_directory "${PROTO_GENERATED_DIR}/${PROTO_RELATIVE_DIR}"
    COMMAND $<TARGET_FILE:protobuf::protoc>
      --proto_path=${PROTO_SOURCE_DIR}
      --cpp_out=${PROTO_GENERATED_DIR}
      ${PROTO_RELATIVE}
    DEPENDS "${PROTO_FILE}" protobuf::protoc
    WORKING_DIRECTORY "${PROTO_SOURCE_DIR}"
    COMMENT "Generating C++ protobuf sources for ${PROTO_RELATIVE}"
    VERBATIM
  )
endforeach()

add_custom_target(generate_protos DEPENDS ${PROTO_GENERATED_SRCS} ${PROTO_GENERATED_HDRS})

add_subdirectory(lib)

add_library(proto_messages ${PROTO_GENERATED_SRCS} ${PROTO_GENERATED_HDRS})
add_dependencies(proto_messages generate_protos)
target_include_directories(proto_messages PUBLIC "${PROTO_GENERATED_DIR}")
target_link_libraries(proto_messages PUBLIC protobuf::libprotobuf)

add_executable(myapp src/main.cpp)
configure_file("${CMAKE_SOURCE_DIR}/src/version.h.in" "${CMAKE_BINARY_DIR}/generated/version.h" @ONLY)
target_include_directories(myapp PRIVATE "${CMAKE_BINARY_DIR}/generated")
target_link_libraries(myapp PRIVATE mathlib proto_messages)

enable_testing()
add_executable(test_math tests/test_math.cpp)
target_link_libraries(test_math PRIVATE mathlib GTest::gtest_main)
add_test(NAME test_math COMMAND test_math)

if(ENABLE_CLANG_TIDY)
  set_property(TARGET mathlib PROPERTY CXX_CLANG_TIDY "${PROJECT_CLANG_TIDY_COMMAND}")
  set_property(TARGET myapp PROPERTY CXX_CLANG_TIDY "${PROJECT_CLANG_TIDY_COMMAND}")
  set_property(TARGET test_math PROPERTY CXX_CLANG_TIDY "${PROJECT_CLANG_TIDY_COMMAND}")
endif()
