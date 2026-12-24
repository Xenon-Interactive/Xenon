### Vulkan SDK (LunarG)

- **Provider:** LunarG, Inc.
- **Website:** https://www.lunarg.com/products/vulkan-sdk/
- **Source / Downloads:** https://vulkan.lunarg.com/sdk/home

The Vulkan SDK is a collection of open-source development tools, libraries, headers, and validation layers maintained and distributed by LunarG.

The SDK does not have an overarching software license. Individual components are distributed under their respective open-source licenses, including MIT, Apache-2.0, and other licenses.

The SDK is downloaded at build time through CMake FetchContent and is not bundled or redistributed with this engine.

For the complete list of component licenses and copyright notices, refer to the official LunarG Vulkan SDK License Registry:

https://vulkan.lunarg.com/license/

### DirectX Shader Compiler (DXC)

- **Provider:** Microsoft Corporation
- **Package:** Microsoft.Direct3D.DXC
- **Source:** https://www.nuget.org/packages/Microsoft.Direct3D.DXC/1.10.2611.19
- **Upstream repository:** https://github.com/microsoft/DirectXShaderCompiler

The DirectX Shader Compiler (DXC) is Microsoft's HLSL compiler based on LLVM/Clang.

The NuGet package contains the DirectX Shader Compiler redistributable and its associated development headers.

**Licensing:**

The package contains the following licenses:

- `LICENSE-LLVM.txt`: Applies to all package files except `d3d12shader.h`. Distributed under the LLVM Release License (University of Illinois/NCSA Open Source License).

  Copyright (c) 2003-2015 University of Illinois at Urbana-Champaign.

- `LICENSE-MIT.txt`: Applies exclusively to `d3d12shader.h`.

The complete license texts are included in the original NuGet package.

This dependency is downloaded at build time through CMake FetchContent and is not bundled or redistributed with this engine.

For further licensing information, refer to the official package:

https://www.nuget.org/packages/Microsoft.Direct3D.DXC/1.10.2611.19

Upstream license information:

https://github.com/microsoft/DirectXShaderCompiler/blob/main/LICENSE.TXT

### DirectX 12 Agility SDK

- **Provider:** Microsoft Corporation
- **Package:** Microsoft.Direct3D.D3D12
- **Source:** https://www.nuget.org/packages/Microsoft.Direct3D.D3D12/1.621.0
- **Official documentation:** https://aka.ms/directx12agility

The DirectX 12 Agility SDK provides updated Direct3D 12 runtime components, development headers, and associated metadata.

**Licensing:**

The NuGet package contains separate license files covering different parts of the SDK:

- `LICENSE.txt`: Applies to all files under `build/native/bin/`. These files are governed by the Microsoft Software License Terms for Microsoft DirectX.
- `LICENSE-CODE.txt`: Applies to all files under `build/native/include/` and `metadata/`. Refer to the license included in the original package for the applicable code licensing terms.

The runtime binaries are proprietary Microsoft software and are not licensed under MIT.

This dependency is downloaded and extracted at build time through CMake. The SDK package and its runtime binaries are not committed to the engine repository or bundled and redistributed with the engine.

For the complete license terms, refer to the original NuGet package:

https://www.nuget.org/packages/Microsoft.Direct3D.D3D12/1.621.0/License

For additional licensing information, refer to:

https://github.com/microsoft/DirectX-Headers/blob/main/LICENSE