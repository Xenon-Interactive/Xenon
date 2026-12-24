# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

cmake_minimum_required(VERSION 4.0 FATAL_ERROR)
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/Build")

# Print the environment variables to a file so that Xenon can parse these
include(Environment)

# Set C++ extensions off and create a compile_commands.json file with its symlink target
include(Extensions)

# Parse Xenon version
include(Version)

# Create the project
if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    project(
        Xenon
        VERSION "${xenon_version_MAJOR}.${xenon_version_MINOR}.${xenon_version_PATCH}"
        LANGUAGES CXX OBJCXX
    )
else()
    project(
        Xenon
        VERSION "${xenon_version_MAJOR}.${xenon_version_MINOR}.${xenon_version_PATCH}"
        LANGUAGES CXX
    )
endif()

include(CTest)

# Parse the system's CPU architecture
include(Architecture)

# Add MSVC miscellaneous pre-configurations
include(MSVC)

# Iff on Windows, create a function that instantiates NuGet's process
include(Nuget)

# Iff on Windows, handle the resources at Resource/Common and Resource/Windows,
# and the shaders at Shader/HLSL
include(WindowsResources)

# Iff on Darwin, handle the resources at Resource/Common and Resource/macOS,
# and the shaders at Shader/MSL
include(DarwinResources)

# Iff on Linux, handle the resources at Resource/Common and Resource/Linux,
# and the shaders at Shader/GLSL
include(LinuxResources)

# Creates the Xenon's library
include(SDK)

# Iff on Windows, fetch and/or use the Agility SDK
include(D3D12)

# Iff on Windows, fetch and/or use DXC
include(DXC)

# Iff on Darwin, use various Apple frameworks
include(Apple)

# Iff on Linux, use Wayland and generate the Wayland protocols
include(Wayland)

# Iff on Linux, fetch and/or use Vulkan
include(Vulkan)

# Platform-specific configurations
include(Platform)

# Compiler-specific configurations
include(Compiler)

# Debug-specific configurations
include(Debug)

# Release-specific configurations
include(Release)

if(BUILD_EDITOR)
    include(Editor)
endif()

if(BUILD_TESTING)
    include(Test)
endif()

if(BUILD_BENCHMARKING)
    include(Benchmark)
endif()

# Create the custom targets
include(Resources)
include(Dependencies)