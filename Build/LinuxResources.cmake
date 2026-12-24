# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    set(
        resources
        COMMAND ${CMAKE_COMMAND}
        -E remove_directory
        "${CMAKE_BINARY_DIR}/Resources"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Resource/Common" "${CMAKE_BINARY_DIR}/Resources"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Resource/Linux" "${CMAKE_BINARY_DIR}/Resources/Platform"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Shader/GLSL" "${CMAKE_BINARY_DIR}/Resources/Shaders"
    )
endif()