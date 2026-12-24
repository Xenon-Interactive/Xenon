# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

add_library(XenonSDK INTERFACE)
add_library(Xenon::Xenon ALIAS XenonSDK)

target_include_directories(XenonSDK INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/Source")

file(
    GLOB_RECURSE XENON_SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/Source/**.cpp"
)
add_library(XenonSources INTERFACE)
add_library(Xenon::Sources ALIAS XenonSources)
if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    file(
        GLOB_RECURSE XENON_OBJCPP_SOURCES CONFIGURE_DEPENDS
        "${CMAKE_CURRENT_SOURCE_DIR}/Source/**.mm"
    )
    target_sources(XenonSources INTERFACE ${XENON_OBJCPP_SOURCES})
endif()
target_sources(XenonSources INTERFACE ${XENON_SOURCES})