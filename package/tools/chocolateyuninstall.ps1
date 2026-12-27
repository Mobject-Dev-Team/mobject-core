# Removes this package's library version from Managed Libraries. Other versions of the same library stay.
# Nothing here needs editing: the library details come from libraryinfo.ps1.
$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
. (Join-Path $toolsDir 'libraryinfo.ps1')

$manLibPath = Join-Path $env:ALLUSERSPROFILE 'Beckhoff\TwinCAT\PlcEngineering\Managed Libraries'
$nameDir = Join-Path $manLibPath "$LibraryVendor\$LibraryName"
$target = Join-Path $nameDir $LibraryVersion

if (Test-Path $target) {
    Remove-Item -Path $target -Recurse -Force
    Write-Host "Removed $LibraryName $LibraryVersion ($LibraryVendor)"
}
# Tidy up empty name and vendor folders.
foreach ($dir in $nameDir, (Split-Path $nameDir -Parent)) {
    if ((Test-Path $dir) -and -not (Get-ChildItem $dir -Force)) { Remove-Item $dir -Force }
}

Get-ChildItem -Path (Join-Path $manLibPath '*') -Include 'cache*' -File -ErrorAction SilentlyContinue | Remove-Item -Force
