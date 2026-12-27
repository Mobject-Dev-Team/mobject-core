# Runs before an upgrade or uninstall: clear XAE's library cache, as Beckhoff's packages do.
$manLibPath = Join-Path $env:ALLUSERSPROFILE 'Beckhoff\TwinCAT\PlcEngineering\Managed Libraries'
Get-ChildItem -Path (Join-Path $manLibPath '*') -Include 'cache*' -File -ErrorAction SilentlyContinue | Remove-Item -Force
