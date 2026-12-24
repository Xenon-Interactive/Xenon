# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

set(CMAKE_EXPORT_COMPILE_COMMANDS On)
set(CMAKE_CXX_EXTENSIONS Off)

# Create a symlink to the generated compile_commands.json at the root folder of Xenon
# This is because clangd's VSC extension expects this file to be at the workspace's root
add_custom_target(
    symlink
    COMMAND ${CMAKE_COMMAND}
    -E create_symlink
    "${CMAKE_BINARY_DIR}/compile_commands.json"
    "${CMAKE_CURRENT_SOURCE_DIR}/compile_commands.json"
)

# Only support Apple Silicon
if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    set(CMAKE_OSX_ARCHITECTURES arm64)
endif()