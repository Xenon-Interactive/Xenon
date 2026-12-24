// Copyright (c) 2027 Samuel Alonso Rodríguez. All rights reserved.
#ifdef xenon_windows
#include <windows.h>
#include <d3d12.h>

extern "C"
{
    __declspec(dllexport) extern const UINT D3D12SDKVersion = D3D12_SDK_VERSION;

    __declspec(dllexport) extern const char* D3D12SDKPath = ".\\";
}

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int)
{

#elifdef xenon_linux
#include <stdlib.h>

int main()
{
    setenv("VK_LAYER_PATH", XENON_VK_PATH, 1);

#else

int main()
{

#endif

    return 0;
}