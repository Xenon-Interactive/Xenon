# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
    add_executable(Xenon WIN32)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    add_executable(Xenon MACOSX_BUNDLE)
    set_target_properties(Xenon PROPERTIES MACOSX_BUNDLE_INFO_PLIST "${CMAKE_CURRENT_SOURCE_DIR}/Build/Information.plist")
else()
    add_executable(Xenon)
endif()

file(
    GLOB_RECURSE XENON_EDITOR_SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/Editor/**.cpp"
)
target_sources(Xenon PRIVATE ${XENON_EDITOR_SOURCES})

if(NOT MSVC)
    target_link_options(Xenon PRIVATE LINKER:-pie)
    target_compile_options(Xenon PRIVATE -fPIE)
endif()

target_link_libraries(Xenon PRIVATE Xenon::Xenon)
target_link_libraries(Xenon PRIVATE Xenon::Sources)