add_library(mathlib SHARED src/math.cpp)
target_include_directories(mathlib PUBLIC include)
set_target_properties(mathlib PROPERTIES
  VERSION ${PROJECT_VERSION}
  SOVERSION ${PROJECT_VERSION_MAJOR}
)
