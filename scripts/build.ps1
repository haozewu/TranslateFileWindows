param(
    [string]$Entry = "main_en2cn.py",
    [string]$Name = "TranslateFileWindows"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")

$venvActivate = Join-Path $root ".qtcreator/Python_3_12_10venv/Scripts/Activate.ps1"
if (-not (Test-Path $venvActivate)) {
    Write-Error "Virtual env activate script not found at $venvActivate"
    exit 1
}

Write-Host "Activating virtual environment ..." -ForegroundColor Cyan
. $venvActivate

$entryPath = Join-Path $root $Entry
if (-not (Test-Path $entryPath)) {
    Write-Error "Entry file not found: $entryPath"
    exit 1
}

$icoPath = Join-Path $root "static/favicon.ico"

$iconArg = @("--icon", $icoPath)
if (-not (Test-Path $icoPath)) {
    Write-Error "favicon.ico not found at $icoPath. Place your icon there before building."
    exit 1
}

$buildDir = Join-Path $root "build"
$distDir = Join-Path $root "dist"

foreach ($dir in @($buildDir, $distDir)) {
    if (Test-Path $dir) {
        Remove-Item -Recurse -Force $dir
    }
}

$dataArg = @("--add-data", "$($root)\\static\\favicon.ico;static")

Write-Host "Building $Name from $entryPath ..." -ForegroundColor Cyan
& pyinstaller --clean --noconfirm --onefile --windowed --name $Name @iconArg @dataArg $entryPath

if ($LASTEXITCODE -ne 0) {
    Write-Error "PyInstaller build failed with exit code $LASTEXITCODE"
    exit $LASTEXITCODE
}

$exePath = Join-Path -Path (Join-Path $root "dist") -ChildPath "$Name.exe"
if (Test-Path $exePath) {
    Write-Host "Build succeeded: $exePath" -ForegroundColor Green
} else {
    Write-Warning "Build finished, but dist/$Name.exe not found."
}
