# Shared by the scripts (dot-sourced): which system this is and where things are. The scripts run in Windows
# PowerShell 5.1 on the PC and in PowerShell 7 (pwsh) on the Mac (W-149), so they use forward slashes and nothing newer
# than 5.1. Sets the location to the repository root.
Set-Location (Split-Path $PSScriptRoot -Parent)
$OnWindows = $env:OS -eq "Windows_NT"
# The Debug app the snapshots and checks start.
$AppExe = if ($OnWindows) { "src/JGlancer.App/bin/Debug/net10.0/jGlancer.exe" } else { "src/JGlancer.App/bin/Debug/net10.0/jGlancer" }
# The published (NativeAOT) app.
$PublishedExe = if ($OnWindows) { "build/publish/jGlancer.exe" } else { "build/publish/jGlancer" }
# libmpv from scripts/deps.ps1 (W-32; the macOS build is chosen in X2).
$MpvLibrary = if ($OnWindows) { "build/deps/mpv-lgpl/libmpv-2.dll" } else { "build/deps/mpv-lgpl-macos/libmpv-2.dylib" }

function Assert-Windows([string] $what) {
    if (-not $OnWindows) { throw "$what runs on Windows only (docs/PLAN.md: the Mac counterpart comes in a later X phase)" }
}
