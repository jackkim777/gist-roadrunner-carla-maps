param(
    [Parameter(Mandatory = $true)]
    [string]$CarlaRoot,

    [switch]$RunImport
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$exportRoot = Join-Path $repoRoot "maps\GIST_MAP\export\roadrunner_snapshot_20260407"
$configPath = Join-Path $repoRoot "maps\GIST_MAP\carla\import_package\GIST_MAP.json"
$target = Join-Path $CarlaRoot "Import\GIST_MAP"

$required = @(
    (Join-Path $exportRoot "GIST_MAP.fbx"),
    (Join-Path $exportRoot "GIST_MAP.xodr"),
    (Join-Path $exportRoot "GIST_MAP.rrdata.xml"),
    $configPath
)

foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required file not found: $path"
    }
}

if (-not (Test-Path -LiteralPath $CarlaRoot)) {
    throw "CARLA root not found: $CarlaRoot"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -LiteralPath (Join-Path $exportRoot "GIST_MAP.fbx") -Destination $target -Force
Copy-Item -LiteralPath (Join-Path $exportRoot "GIST_MAP.xodr") -Destination $target -Force
Copy-Item -LiteralPath (Join-Path $exportRoot "GIST_MAP.rrdata.xml") -Destination $target -Force
Copy-Item -LiteralPath $configPath -Destination $target -Force

Write-Host "Prepared CARLA import package: $target"

if ($RunImport) {
    $importScript = Join-Path $CarlaRoot "Util\BuildTools\Import.py"
    if (-not (Test-Path -LiteralPath $importScript)) {
        throw "CARLA Import.py not found: $importScript"
    }
    Push-Location $CarlaRoot
    try {
        python $importScript --package GIST_MAP --no-carla-materials
        if ($LASTEXITCODE -ne 0) {
            throw "CARLA import failed with exit code $LASTEXITCODE"
        }
    }
    finally {
        Pop-Location
    }
}

