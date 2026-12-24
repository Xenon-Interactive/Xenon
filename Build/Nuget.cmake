# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
    find_program(NUGET_EXECUTABLE NAMES nuget.exe nuget REQUIRED)
    set(NUGET_PACKAGES_DIR "${CMAKE_CURRENT_SOURCE_DIR}/ThirdParty")

    function(nuget_install PACKAGE VERSION OUT_VAR)
        set(PACKAGE_DIR "${NUGET_PACKAGES_DIR}/${PACKAGE}.${VERSION}")
        set(${OUT_VAR} "${PACKAGE_DIR}" PARENT_SCOPE)
        if(NOT EXISTS "${PACKAGE_DIR}")
            execute_process(
                COMMAND "${NUGET_EXECUTABLE}"
                install "${PACKAGE}"
                -Version "${VERSION}"
                -OutputDirectory "${NUGET_PACKAGES_DIR}"
                -Source "https://api.nuget.org/v3/index.json"
                -NonInteractive
                RESULT_VARIABLE RESULT
            )

            if(NOT RESULT EQUAL 0)
                message(FATAL_ERROR "Failed to install NuGet package ${PACKAGE} ${VERSION}")
            endif()
        endif()
    endfunction()
endif()