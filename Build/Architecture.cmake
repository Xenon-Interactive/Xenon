# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

string(TOLOWER "${CMAKE_SYSTEM_PROCESSOR}" _xenon_processor)
string(STRIP "${_xenon_processor}" _xenon_processor)

if(_xenon_processor MATCHES "^(arm64|aarch64|armv8-a|armv8a)$")
    set(XENON_ARCHITECTURE "arm64")
elseif(_xenon_processor MATCHES "^(amd64|x64|x86_64|x86-64|x86_64h)$")
    set(XENON_ARCHITECTURE "amd64")
else()
    message(
        FATAL_ERROR
        "Unsupported architecture '${CMAKE_SYSTEM_PROCESSOR}', Xenon only supports ARM64 or AMD64."
    )
endif()