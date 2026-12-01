param(
    [Parameter(Mandatory = $true)]
    [string]$CarlaRoot,

    [switch]$Force
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repoRoot "maps\GIST_REAR_GATE\carla\Content\Failure_case_03"
$contentRoot = Join-Path $CarlaRoot "Unreal\CarlaUE4\Content"
$target = Join-Path $contentRoot "Failure_case_03"

if (-not (Test-Path -LiteralPath $source)) {
    throw "Source asset folder not found: $source"
}

if (-not (Test-Path -LiteralPath $contentRoot)) {
    throw "CARLA Content folder not found: $contentRoot"
}

if ((Test-Path -LiteralPath $target) -and -not $Force) {
    throw "Target already exists: $target. Use -Force only if merging is intended."
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $source "*") -Destination $target -Recurse -Force

Write-Host "Installed GIST Rear Gate CARLA assets."
Write-Host "Internal map path: /Game/Failure_case_03/Maps/Failure_case_03/Failure_case_03"

