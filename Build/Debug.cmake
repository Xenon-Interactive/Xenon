# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

target_compile_definitions(XenonSDK INTERFACE $<$<CONFIG:Debug>:xenon_debug=1>)

if(MSVC)
    target_link_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:/DEBUG>)
    target_compile_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:/Od /Zi /Zf /ZH:SHA512>)
else()
    target_link_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:-g>)
    target_compile_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:-Og>)
    if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
        target_compile_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:-g3 -ggdb3 -gdwarf-5>)
    else()
        target_compile_options(XenonSDK INTERFACE $<$<CONFIG:Debug>:-g -fdebug-default-version=5>)
    endif()
endif()