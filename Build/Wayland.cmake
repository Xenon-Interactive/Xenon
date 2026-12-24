# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    set(XENON_WAYLAND_PROTOCOLS "")
    set(WAYLAND_PROTOCOLS_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/ThirdParty/Wayland")
    target_include_directories(XenonSDK INTERFACE "${WAYLAND_PROTOCOLS_ROOT}")
    list(
        APPEND resources
        COMMAND ${CMAKE_COMMAND}
        -E make_directory
        "${WAYLAND_PROTOCOLS_ROOT}"
    )

    find_package(PkgConfig REQUIRED)
    pkg_check_modules(WAYLAND REQUIRED IMPORTED_TARGET wayland-client)
    pkg_check_modules(WAYLAND_PROTOCOLS REQUIRED wayland-protocols)
    pkg_get_variable(WAYLAND_PROTOCOLS_DIR wayland-protocols pkgdatadir)
    find_program(WAYLAND_SCANNER wayland-scanner REQUIRED)
    target_link_libraries(XenonSDK INTERFACE PkgConfig::WAYLAND)

    function(wayland_protocol)
        set(options)
        set(oneValueArgs)
        set(multiValueArgs XMLS)
        cmake_parse_arguments(
            XENON_PROTOCOL "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN}
        )
        if(NOT XENON_PROTOCOL_XMLS)
            message(FATAL_ERROR "Missing wayland protocols")
        endif()

        foreach(xml ${XENON_PROTO_XMLS})
            set(XML "${WAYLAND_PROTOCOLS_DIR}/stable/${xml}.xml")
            set(HEADER "${WAYLAND_PROTOCOLS_ROOT}/${xml}-client-protocol.h")
            set(SOURCE "${WAYLAND_PROTOCOLS_ROOT}/${xml}-client-protocol.c")

            list(APPEND XENON_WAYLAND_PROTOCOLS "${SOURCE}")
            set(XENON_WAYLAND_PROTOCOLS "${XENON_WAYLAND_PROTOCOLS}" PARENT_SCOPE)
            
            add_custom_command(
                OUTPUT ${HEADER} ${SOURCE}
                COMMAND ${WAYLAND_SCANNER}
                client-header ${XML} ${HEADER}
                COMMAND ${WAYLAND_SCANNER}
                private-code ${XML} ${SOURCE}
                DEPENDS ${XML}
                VERBATIM
            )
        endforeach()
    endfunction()

    # add protocols here
    

    target_sources(XenonSDK INTERFACE ${XENON_WAYLAND_PROTOCOLS})
endif()