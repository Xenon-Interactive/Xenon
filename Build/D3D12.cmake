# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
    nuget_install("Microsoft.Direct3D.D3D12" "1.621.0" AGILITY_ROOT)

    if(XENON_ARCHITECTURE STREQUAL "arm64")
        set(
            dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${AGILITY_ROOT}/build/native/bin/arm64/D3D12Core.dll" "${CMAKE_BINARY_DIR}"
        )
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${AGILITY_ROOT}/build/native/bin/arm64/d3d12SDKLayers.dll" "${CMAKE_BINARY_DIR}"
        )
    else()
        set(
            dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${AGILITY_ROOT}/build/native/bin/x64/D3D12Core.dll" "${CMAKE_BINARY_DIR}"
        )
        list(
            APPEND dependencies
            COMMAND ${CMAKE_COMMAND}
            -E copy_if_different
            "${AGILITY_ROOT}/build/native/bin/x64/d3d12SDKLayers.dll" "${CMAKE_BINARY_DIR}"
        )
    endif()

    target_include_directories(XenonSDK INTERFACE "${AGILITY_ROOT}/build/native/include")
    target_link_libraries(XenonSDK INTERFACE dxguid dxgi d3d12)
endif()