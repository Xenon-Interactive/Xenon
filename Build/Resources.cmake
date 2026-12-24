# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

set(XENON_RESOURCE_COMMON_DIR "${CMAKE_CURRENT_SOURCE_DIR}/Resource/Common")

foreach(DIRECTORY IN ITEMS "Platform" "Shaders")
    if(IS_DIRECTORY "${XENON_RESOURCE_COMMON_DIR}/${DIRECTORY}")
        message(
            FATAL_ERROR
            "Unexpected resource directory found: "
            "${XENON_RESOURCE_COMMON_DIR}/${DIRECTORY}\n"
            "Please remove this directory before configuring Xenon."
        )
    endif()
endforeach()

add_custom_target(resources ${resources})