# Copyright (c) 2027 Xenon Interactive. All rights reserved.

if(XENON_ENVIRONMENT)
    execute_process(COMMAND ${CMAKE_COMMAND} -E environment OUTPUT_FILE "${CMAKE_CURRENT_SOURCE_DIR}/Source/Environment.xenon")
endif()