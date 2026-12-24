# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    find_library(FOUNDATION NAMES Foundation REQUIRED)
    find_library(APPKIT NAMES AppKit REQUIRED)
    find_library(QUARTZCORE NAMES QuartzCore REQUIRED)
    find_library(METAL NAMES Metal REQUIRED)

    target_link_libraries(XenonSDK INTERFACE ${FOUNDATION} ${APPKIT} ${QUARTZCORE} ${METAL})
endif()