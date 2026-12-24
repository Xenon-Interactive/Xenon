# Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.

if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    set(VULKAN_PATH "${CMAKE_CURRENT_SOURCE_DIR}/ThirdParty/Vulkan")
    set(VULKAN_VERSION "1.4.370.0")
    set(VULKAN_ROOT "${VULKAN_PATH}/${VULKAN_VERSION}")
    set(XENON_VK_PATH "${VULKAN_ROOT}/x86_64/share/vulkan/explicit_layer.d")
    target_compile_definitions(
        XenonSDK INTERFACE XENON_VK_PATH="${XENON_VK_PATH}"
    )

    if(NOT EXISTS "${VULKAN_ROOT}")
        include(FetchContent)
        FetchContent_Declare(
            VULKAN_URL
            URL "https://sdk.lunarg.com/sdk/download/${VULKAN_VERSION}/linux/vulkansdk-linux-x86_64-${VULKAN_VERSION}.tar.xz"
            SOURCE_DIR "${VULKAN_ROOT}"
        )
        FetchContent_MakeAvailable(VULKAN_URL)
    endif()
    
    set(ENV{VULKAN_SDK} "${VULKAN_ROOT}/x86_64")
    find_package(Vulkan REQUIRED)
    target_link_libraries(XenonSDK INTERFACE Vulkan::Vulkan)
endif()