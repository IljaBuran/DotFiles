param(
    [Parameter(Mandatory)]
    [string]$File
)

$ErrorActionPreference = 'Stop'

& "actcl"

$source       = (Resolve-Path $File).Path
$name         = [IO.Path]::GetFileNameWithoutExtension($source)
$outputFolder = Join-Path (Split-Path $source) 'Build'

New-Item -ItemType Directory -Force -Path $outputFolder | Out-Null

$out = Join-Path $outputFolder $name

$clArgs = @(
    '/std:c++latest'
    '/W4'
    '/EHsc'
    '/Zi'
    '/O2'
    '/nologo'
    "/Fe:$out.exe"
    "/Fd:$out.pdb"
    "/Fo:$out.obj"
    $source
)

Write-Host "cl $($clArgs -join ' ')" -ForegroundColor DarkGray

& cl @clArgs

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build succeeded" -ForegroundColor Green
} else {
    Write-Host "Build failed ($LASTEXITCODE)" -ForegroundColor Red
}

exit $LASTEXITCODE
