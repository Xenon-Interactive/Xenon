# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
    nuget_install("Microsoft.Direct3D.DXC" "1.10.2611.19" DXC_ROOT)

    if(XENON_ARCHITECTURE STREQUAL "arm64")
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${DXC_ROOT}/build/native/bin/arm64/dxcompiler.dll" "${CMAKE_BINARY_DIR}"
        )
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${DXC_ROOT}/build/native/bin/arm64/dxil.dll" "${CMAKE_BINARY_DIR}"
        )
        target_link_directories(XenonSDK INTERFACE "${DXC_ROOT}/build/native/lib/arm64")
    else()
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${DXC_ROOT}/build/native/bin/x64/dxcompiler.dll" "${CMAKE_BINARY_DIR}"
        )
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${DXC_ROOT}/build/native/bin/x64/dxil.dll" "${CMAKE_BINARY_DIR}"
        )
        target_link_directories(XenonSDK INTERFACE "${DXC_ROOT}/build/native/lib/x64")
    endif()
    target_include_directories(XenonSDK INTERFACE "${DXC_ROOT}/build/native/include")
    target_link_libraries(XenonSDK INTERFACE dxcompiler dxil)
endif()