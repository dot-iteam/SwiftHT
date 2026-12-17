param(
    [ValidateSet('build', 'run')]
    [string]$Action = 'run'
)

$ErrorActionPreference = 'Stop'
$compiler = $env:SWIFTHT_WIN_EMBEDDED_SWIFT
if (-not $compiler) {
    $compiler = (Get-Command win-embedded-swift.exe, win-embedded-swift.cmd -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1).Source
}
if (-not $compiler) {
    throw 'Add win-embedded-swift to PATH or set SWIFTHT_WIN_EMBEDDED_SWIFT to its launcher path.'
}

$root = Split-Path -Parent $PSScriptRoot
$output = Join-Path $root '.build\embedded-windows'
$module = Join-Path $output 'SwiftHT.swiftmodule'
$program = Join-Path $output 'SwiftHTEmbeddedSmoke.exe'
$sources = (Get-ChildItem (Join-Path $root 'Sources\SwiftHT') -Filter '*.swift' -File).FullName
$smoke = Join-Path $root 'Tests\SwiftHTEmbeddedSmoke\main.swift'
New-Item -ItemType Directory -Force -Path $output | Out-Null

# Embedded Swift specializes the imported module in the executable.
& $compiler swiftc -swift-version 6 -O -g -parse-as-library -module-name SwiftHT @sources -emit-module -emit-module-path $module
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $compiler swiftc -swift-version 6 -O -g -debug-info-format=codeview -use-ld=lld -Xlinker /DEBUG -I $output $smoke -o $program
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if ($Action -eq 'run') {
    & $program
    exit $LASTEXITCODE
}
