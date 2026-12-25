cmake_minimum_required(VERSION 3.25)
project(snake LANGUAGES C CXX)

# Language standards
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Collect sources (explicitly include gl.c; exclude any backup/scratch files)
file(GLOB_RECURSE PROJECT_C_SOURCES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/src/*.c")
file(GLOB_RECURSE PROJECT_CXX_SOURCES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/src/*.cpp")

add_executable(${PROJECT_NAME}
    ${PROJECT_C_SOURCES}
    ${PROJECT_CXX_SOURCES}
 "inc/backround.h")

# Per-file standards (explicitly guards mixed C/C++ translation units in VS 2026)
set_source_files_properties(${PROJECT_C_SOURCES} PROPERTIES LANGUAGE C)
target_compile_features(${PROJECT_NAME} PRIVATE c_std_11 cxx_std_17)

# Headers: glad/, GLFW/, KHR/, and custom .h files in inc/
target_include_directories(${PROJECT_NAME} PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/inc"
)

# Prebuilt static GLFW library
set(GLFW_LIB "${CMAKE_CURRENT_SOURCE_DIR}/lib/glfw3.lib")
if(NOT EXISTS "${GLFW_LIB}")
    message(FATAL_ERROR "Missing prebuilt library: ${GLFW_LIB}")
endif()

find_package(OpenGL REQUIRED)

target_link_libraries(${PROJECT_NAME} PRIVATE
    "${GLFW_LIB}"
    OpenGL::GL
    gdi32
    shell32
    user32
)

# MSVC-specific defaults for Visual Studio 2026
if(MSVC)
    target_compile_definitions(${PROJECT_NAME} PRIVATE
        WIN32_LEAN_AND_MEAN
        NOMINMAX
        _CRT_SECURE_NO_WARNINGS
    )
    target_compile_options(${PROJECT_NAME} PRIVATE
        /W4
        /permissive-
        /MP
    )
    set_property(TARGET ${PROJECT_NAME} PROPERTY VS_DEBUGGER_WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}")
endif()