param(
    [ValidateSet("amd64", "arm64")]
    [string]$TargetArch = "amd64"
)

$ErrorActionPreference = "Stop"

# Locate vswhere.
$vswhere = Join-Path ${env:ProgramFiles(x86)} `
    "Microsoft Visual Studio\Installer\vswhere.exe"

if (-not (Test-Path $vswhere)) {
    throw "vswhere.exe not found."
}

# Locate the latest Visual Studio installation with MSVC.
$vsInstallPath = & $vswhere `
    -latest `
    -products '*' `
    -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
    -property installationPath

if ($LASTEXITCODE -ne 0 -or -not $vsInstallPath) {
    throw "No Visual Studio installation with MSVC was found."
}

$vsInstallPath = $vsInstallPath.Trim()

Write-Host "Visual Studio: $vsInstallPath"
Write-Host "Target architecture: $TargetArch"

# Locate the PowerShell-native developer shell initializer.
$vsDevShell = Join-Path $vsInstallPath `
    "Common7\Tools\Launch-VsDevShell.ps1"

if (-not (Test-Path $vsDevShell)) {
    throw "Launch-VsDevShell.ps1 not found: $vsDevShell"
}

# Initialize the current PowerShell process.
& $vsDevShell `
    -Arch $TargetArch `
    -HostArch amd64 `
    -SkipAutomaticLocation

# Verify compiler and linker availability.
$cl = Get-Command cl.exe -ErrorAction SilentlyContinue
$link = Get-Command link.exe -ErrorAction SilentlyContinue

if (-not $cl -or -not $link) {
    throw "MSVC initialization failed."
}

Write-Host "MSVC initialized successfully!"
Write-Host "Compiler: $($cl.Source)"
Write-Host "Linker:   $($link.Source)"
Write-Host "Toolset:  $env:VCToolsVersion"
Write-Host "SDK:      $env:WindowsSDKVersion"