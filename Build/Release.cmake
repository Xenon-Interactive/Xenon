# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(MSVC)
    target_link_options(XenonSDK INTERFACE $<$<CONFIG:Release>:/LTCG /OPT:REF,ICF,LBR>)
    target_compile_options(
        XenonSDK INTERFACE $<$<CONFIG:Release>:/Oi /GL /Ox /GA /GF /Gw /Gy /jumptablerdata>
    )
else()
    target_compile_options(XenonSDK INTERFACE $<$<CONFIG:Release>:-fno-ident -O3>)
    if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
        target_link_options(
            XenonSDK INTERFACE $<$<CONFIG:Release>:-flto=auto LINKER:--gc-sections>
        )
    else()
        target_link_options(XenonSDK INTERFACE $<$<CONFIG:Release>:-dead-strip -flto=full>)
    endif()
endif()