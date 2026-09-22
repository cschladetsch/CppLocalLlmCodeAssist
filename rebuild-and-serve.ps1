<#
.SYNOPSIS
    Rebuilds cppcoder (picking up the patched ChatServer.cpp) and starts
    `--serve`, reusing the repo's own r.ps1/t.ps1 launcher so there's no
    duplicated build logic.
.NOTES
    Run this from inside C:\Users\chris\local\repos\CppLocalLlmCodeAssist,
    or just double-click it there / run it with that as the working dir.
#>
[CmdletBinding()]
param(
    [switch]$Clean
)
$ErrorActionPreference = 'Stop'

Set-Location -Path (Split-Path -Parent $MyInvocation.MyCommand.Path)

# If this script isn't sitting in the repo itself, cd there explicitly.
if (-not (Test-Path .\r.ps1)) {
    Set-Location 'C:\Users\chris\local\repos\CppLocalLlmCodeAssist'
}

Write-Host "Rebuilding cppcoder with the patched ChatServer.cpp..." -ForegroundColor Cyan

# -SkipBuild is intentionally NOT passed, so this always rebuilds. Add
# -Clean if you want a full from-scratch rebuild (slower, but safest if
# you suspect stale object files).
.\r.ps1 -Clean:$Clean
