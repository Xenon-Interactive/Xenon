# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(MSVC)
    target_compile_definitions(XenonSDK INTERFACE _HAS_EXCEPTIONS=0)
    target_link_options(XenonSDK INTERFACE /nologo /WX)
    target_compile_options(
        XenonSDK INTERFACE
        /std:c++latest
        /nologo
        /options:strict
        /bigobj
        /utf-8
        /permissive-
        /Zc:checkGwOdr
        /Zc:__cplusplus
        /Zc:preprocessor
        /volatile:iso
        /MP
        /WX
        /W4
        /EHs-c-
        /GR-
    )
else()
    if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
        target_compile_definitions(XenonSDK INTERFACE _UNICODE=1)
        target_compile_options(XenonSDK INTERFACE -municode)
    elseif(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
        target_link_options(XenonSDK INTERFACE -static-libgcc -static-libstdc++)
    endif()

    target_compile_features(XenonSDK INTERFACE cxx_std_26)
    target_link_options(XenonSDK INTERFACE -pthread)
    target_compile_options(
        XenonSDK INTERFACE
        -pthread
        -nologo
        -Werror
        -Wall
        -Wextra
        -Wpedantic
        -Wshadow
        -Wconversion
        -Wsign-conversion
        -fno-rtti
        -fno-exceptions
    )
endif()