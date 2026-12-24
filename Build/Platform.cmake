# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
    target_compile_definitions(XenonSDK INTERFACE WIN32_LEAN_AND_MEAN=1 xenon_windows=1)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    target_compile_definitions(XenonSDK INTERFACE xenon_darwin=1)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    target_compile_definitions(XenonSDK INTERFACE xenon_linux=1)
else()
    message(
        FATAL_ERROR "Unsupported platform: '${CMAKE_SYSTEM_NAME}'. "
        "Xenon only supports Windows, macOS (Darwin), and Linux."
    )
endif()