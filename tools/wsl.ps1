#!/usr/bin/env pwsh
# Jalankan perintah bash di WSL dari Windows.
# Pemakaian: pwsh tools/wsl.ps1 "rea --version"
#            pwsh tools/wsl.ps1 "cd ~/projek && npm test"
param(
    [Parameter(Mandatory = $true, ValueFromRemainingArguments = $true)]
    [string[]]$Command
)

$ErrorActionPreference = 'Stop'

$joined = ($Command -join ' ')
& wsl -e bash -lc $joined
exit $LASTEXITCODE
