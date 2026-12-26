# Installs the PLC library by copying the folder XAE produced into Managed Libraries.
# This is what Beckhoff's own library packages do (their MSI only copies these files).
# Nothing here needs editing: the library details come from libraryinfo.ps1.
$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
. (Join-Path $toolsDir 'libraryinfo.ps1')

$manLibPath = Join-Path $env:ALLUSERSPROFILE 'Beckhoff\TwinCAT\PlcEngineering\Managed Libraries'
$target = Join-Path $manLibPath "$LibraryVendor\$LibraryName\$LibraryVersion"
$source = Join-Path $toolsDir 'library'

if (-not (Test-Path (Join-Path $source 'projectinfo'))) {
    throw "Library files not found in $source (run scripts\collect-library.ps1 before packing)."
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $source '*') -Destination $target -Force
Write-Host "Installed $LibraryName $LibraryVersion ($LibraryVendor) to $target"

# XAE rebuilds its library cache on the next scan.
Get-ChildItem -Path (Join-Path $manLibPath '*') -Include 'cache*' -File -ErrorAction SilentlyContinue | Remove-Item -Force
