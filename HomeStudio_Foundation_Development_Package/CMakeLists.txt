cmake_minimum_required(VERSION 3.24)
project(HomeStudio VERSION 0.1.0 LANGUAGES CXX)

option(HOMESTUDIO_WITH_QT "Build Qt desktop/mobile UI shell" OFF)
option(HOMESTUDIO_BUILD_TESTS "Build tests" ON)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(homestudio_core
    src/core/project_service.cpp
    src/core/catalogue_service.cpp
    src/core/geometry_service.cpp
)
target_include_directories(homestudio_core PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
)
target_compile_features(homestudio_core PUBLIC cxx_std_20)

if(MSVC)
  target_compile_options(homestudio_core PRIVATE /W4 /permissive-)
else()
  target_compile_options(homestudio_core PRIVATE -Wall -Wextra -Wpedantic)
endif()

add_executable(homestudio src/app/main.cpp)
target_link_libraries(homestudio PRIVATE homestudio_core)

if(HOMESTUDIO_WITH_QT)
  find_package(Qt6 6.5 REQUIRED COMPONENTS Core Gui Widgets Quick)
  target_compile_definitions(homestudio PRIVATE HOMESTUDIO_WITH_QT=1)
  target_link_libraries(homestudio PRIVATE Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Quick)
endif()

if(HOMESTUDIO_BUILD_TESTS)
  enable_testing()
  add_executable(homestudio_tests tests/test_smoke.cpp)
  target_link_libraries(homestudio_tests PRIVATE homestudio_core)
  add_test(NAME homestudio_smoke COMMAND homestudio_tests)
endif()
