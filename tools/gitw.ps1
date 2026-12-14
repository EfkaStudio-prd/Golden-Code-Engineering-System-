#!/usr/bin/env pwsh
# Jalankan git untuk repo ini lewat WSL, karena SSH key GitHub ada di WSL.
# Pemakaian: pwsh tools/gitw.ps1 status
#            pwsh tools/gitw.ps1 commit -am "pesan"
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$GitArgs
)

$ErrorActionPreference = 'Stop'

$repo = Split-Path -Parent $PSScriptRoot
$drive = $repo.Substring(0, 1).ToLowerInvariant()
$rest = $repo.Substring(2).Replace('\', '/')
$wslPath = "/mnt/$drive$rest"

if (-not $GitArgs -or $GitArgs.Count -eq 0) {
    $GitArgs = @('status', '--short', '--branch')
}

& wsl -e git -C $wslPath @GitArgs
exit $LASTEXITCODE
