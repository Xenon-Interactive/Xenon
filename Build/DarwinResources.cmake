# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    set(
        resources
        COMMAND ${CMAKE_COMMAND}
        -E remove_directory
        "$<TARGET_BUNDLE_CONTENT_DIR:Xenon>/Resources"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Resource/Common"
        "$<TARGET_BUNDLE_CONTENT_DIR:Xenon>/Resources"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Resource/macOS"
        "$<TARGET_BUNDLE_CONTENT_DIR:Xenon>/Resources/Platform"
    )
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E copy_directory
        "${CMAKE_CURRENT_SOURCE_DIR}/Shader/MSL"
        "$<TARGET_BUNDLE_CONTENT_DIR:Xenon>/Resources/Shaders"
    )
endif()