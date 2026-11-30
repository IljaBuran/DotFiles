if (-not (Get-Command cl.exe -ErrorAction SilentlyContinue))
{
    $vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    $vsPath  = & $vswhere -latest -products * `
        -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 `
        -property installationPath

    if (-not $vsPath) { throw "Visual Studio with C++ tools not found" }

    & "$vsPath\Common7\Tools\Launch-VsDevShell.ps1" -Arch amd64 -HostArch amd64 -SkipAutomaticLocation

    if (-not (Get-Command cl.exe -ErrorAction SilentlyContinue)) {
        throw "Failed to activate MSVC toolchain"
    }
    Write-Host "MSVC Toolchain activated" -ForegroundColor Cyan
}
