# Copyright (c) 2027 Xenon Interactive. All rights reserved.

set(XENON_TEST "${CMAKE_CURRENT_SOURCE_DIR}/Test")

add_custom_target(
    tests
    COMMAND "${CMAKE_CTEST_COMMAND}"
    --output-on-failure
    -C "$<CONFIG>"
    -R "^xenon_test_"
    WORKING_DIRECTORY "${CMAKE_BINARY_DIR}"
    USES_TERMINAL
    VERBATIM
)

function(xenon_test TEST_SOURCE BUNDLE)
    if(NOT DEFINED BUNDLE)
        set(BUNDLE Off)
    endif()
    cmake_path(
        ABSOLUTE_PATH TEST_SOURCE
        BASE_DIRECTORY "${XENON_TEST}"
        NORMALIZE
        OUTPUT_VARIABLE TEST_SOURCE_ABS
    )
    file(RELATIVE_PATH REL_PATH "${XENON_TEST}" "${TEST_SOURCE_ABS}")
    string(MAKE_C_IDENTIFIER "${REL_PATH}" TARGET_SUFFIX)
    set(TARGET_NAME "xenon_test_${TARGET_SUFFIX}")

    if(BUNDLE)
        if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
            add_executable(${TARGET_NAME} WIN32 "${TEST_SOURCE_ABS}" ${ARGN})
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

            add_executable(${TARGET_NAME} MACOSX_BUNDLE "${TEST_SOURCE_ABS}" ${ARGN})
            set_target_properties(
                ${TARGET_NAME}
                PROPERTIES MACOSX_BUNDLE_INFO_PLIST
                "${CMAKE_CURRENT_SOURCE_DIR}/Build/Information.plist"
            )
        else()
            add_executable(${TARGET_NAME} "${TEST_SOURCE_ABS}" ${ARGN})
        endif()
    else()
        add_executable(${TARGET_NAME} "${TEST_SOURCE_ABS}" ${ARGN})
    endif()

    if(NOT MSVC)
        target_link_options(${TARGET_NAME} PRIVATE LINKER:-pie)
        target_compile_options(${TARGET_NAME} PRIVATE -fPIE)
    endif()

    target_link_libraries(${TARGET_NAME} PRIVATE Xenon::Xenon)

    add_test(NAME ${TARGET_NAME} COMMAND ${TARGET_NAME})

    if(BUNDLE AND CMAKE_SYSTEM_NAME STREQUAL "Linux")
        if(XENON_CI)
            set_tests_properties(${TARGET_NAME} PROPERTIES ENVIRONMENT "VK_LAYER_PATH=${XENON_VK_PATH};WAYLAND_DISPLAY=wayland-0")
        else()
            set_tests_properties(${TARGET_NAME} PROPERTIES ENVIRONMENT "VK_LAYER_PATH=${XENON_VK_PATH}")
        endif()
    endif()

    add_dependencies(tests ${TARGET_NAME})
endfunction()

# the tests
xenon_test("${XENON_TEST}/Core/Safety.cpp" Off)