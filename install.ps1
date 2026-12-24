# MySkills is now SuperSkills: run the current installer.
param([switch]$NoOpen, [switch]$NoStart, [switch]$NoShortcut)
$ErrorActionPreference = 'Stop'
$Script = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString() + '.ps1')
try {
    Invoke-WebRequest https://raw.githubusercontent.com/jdjuan/superskills/main/install.ps1 -OutFile $Script
    & $Script @PSBoundParameters
} finally { Remove-Item -Force -ErrorAction SilentlyContinue $Script }
