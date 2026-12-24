# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

foreach(level MAJOR MINOR PATCH)
    file(
        STRINGS "${CMAKE_CURRENT_SOURCE_DIR}/Source/Detail/Version.hpp"
        xenon_${level}
        REGEX "^#define XENON_${level}_VERSION [0-9]+$"
    )

    if(NOT xenon_${level})
        message(FATAL_ERROR "Unable to determine Xenon's ${level} version")
    endif()

    string(REGEX MATCH "([0-9]+)" xenon_version_${level} "${xenon_${level}}")
endforeach()