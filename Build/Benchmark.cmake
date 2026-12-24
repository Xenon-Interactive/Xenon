# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

set(XENON_BENCH "${CMAKE_CURRENT_SOURCE_DIR}/Benchmark")

function(xenon_bench BENCH_SOURCE BUNDLE)
    if(NOT DEFINED BUNDLE)
        set(BUNDLE Off)
    endif()
    cmake_path(
        ABSOLUTE_PATH BENCH_SOURCE
        BASE_DIRECTORY "${XENON_BENCH}"
        NORMALIZE
        OUTPUT_VARIABLE BENCH_SOURCE_ABS
    )
    file(RELATIVE_PATH REL_PATH "${XENON_BENCH}" "${BENCH_SOURCE_ABS}")    
    string(MAKE_C_IDENTIFIER "${REL_PATH}" TARGET_SUFFIX)
    set(TARGET_NAME "xenon_bench_${TARGET_SUFFIX}")
    set_property(
        GLOBAL APPEND
        PROPERTY xenon_bench_commands_global
        COMMAND "$<TARGET_FILE:${TARGET_NAME}>"
    )

    if(BUNDLE)
        if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
            add_executable(${TARGET_NAME} WIN32 "${BENCH_SOURCE_ABS}" ${ARGN})
        elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
            set(
                resources
                COMMAND ${CMAKE_COMMAND}
                -E remove_directory
                "$<TARGET_BUNDLE_CONTENT_DIR:${TARGET_NAME}>/Resources"
            )
            list(
                APPEND resources
                COMMAND ${CMAKE_COMMAND}
                -E copy_directory
                "${CMAKE_CURRENT_SOURCE_DIR}/Resource/Common"
                "$<TARGET_BUNDLE_CONTENT_DIR:${TARGET_NAME}>/Resources"
            )
            list(
                APPEND resources
                COMMAND ${CMAKE_COMMAND}
                -E copy_directory
                "${CMAKE_CURRENT_SOURCE_DIR}/Resource/macOS"
                "$<TARGET_BUNDLE_CONTENT_DIR:${TARGET_NAME}>/Resources/Platform"
            )
            list(
                APPEND resources
                COMMAND ${CMAKE_COMMAND}
                -E copy_directory
                "${CMAKE_CURRENT_SOURCE_DIR}/Shader/MSL"
                "$<TARGET_BUNDLE_CONTENT_DIR:${TARGET_NAME}>/Resources/Shaders"
            )

            add_executable(${TARGET_NAME} MACOSX_BUNDLE "${BENCH_SOURCE_ABS}" ${ARGN})
            set_target_properties(
                ${TARGET_NAME}
                PROPERTIES MACOSX_BUNDLE_INFO_PLIST
                "${CMAKE_CURRENT_SOURCE_DIR}/Build/Information.plist"
            )
        else()
            add_executable(${TARGET_NAME} "${BENCH_SOURCE_ABS}" ${ARGN})
        endif()
    else()
        add_executable(${TARGET_NAME} "${TEST_SOURCE_ABS}" ${ARGN})
    endif()
    
    if(NOT MSVC)
        target_link_options(${TARGET_NAME} PRIVATE LINKER:-pie)
        target_compile_options(${TARGET_NAME} PRIVATE -fPIE)
    endif()
    
    target_link_libraries(${TARGET_NAME} PRIVATE Xenon::Xenon)
endfunction()

# the benchmarks


get_property(xenon_bench_commands GLOBAL PROPERTY xenon_bench_commands_global)
if(xenon_bench_commands)
    add_custom_target(
        benchmarks
        ${xenon_bench_commands}
        WORKING_DIRECTORY "${CMAKE_BINARY_DIR}"
        USES_TERMINAL
        VERBATIM
    )
else()
    add_custom_target(
        benchmarks
        WORKING_DIRECTORY "${CMAKE_BINARY_DIR}"
        VERBATIM
    )
endif()