param(
    [switch]$Clean,
    [switch]$Symbols,
    [Alias('ShowCompileCommands')]
    [switch]$BuildVerbose,
    [switch]$NoSummary,
    [switch]$NoColor,
    [switch]$NoCleanup,
    [string]$Qt,
    [string]$VcVars,
    [string]$LogDir,
    [string]$TileZedLog,
    [string]$WorldEdLog,
    [string]$TileZedPath,
    [string]$WorldEdPath,
    [switch]$SkipBuild,
    [switch]$SkipRelease,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$PassThrough
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$tiledDir = Join-Path $root 'tiled'
$worldedDir = Join-Path $root 'pzworlded'
$sharedDir = Join-Path $root 'shared'
$releaseDir = Join-Path $root 'release'

function Get-BuildArgs {
    param(
        [string]$ProjectName
    )

    $args = @()

    if ($Clean) { $args += '-clean' }
    if ($Symbols) { $args += '-symbols' }
    if ($BuildVerbose) { $args += '-verbose' }
    if ($NoSummary) { $args += '-nosummary' }
    if ($NoColor) { $args += '-nocolor' }
    if ($NoCleanup) { $args += '-nocleanup' }
    if ($Qt) { $args += @('-qt', $Qt) }
    if ($VcVars) { $args += @('-vcvars', $VcVars) }

    if ($ProjectName -eq 'TileZed') {
        if ($TileZedLog) { $args += @('-log', $TileZedLog) }
        if ($TileZedPath) { $args += @('-path', $TileZedPath) }
    }
    else {
        if ($WorldEdLog) { $args += @('-log', $WorldEdLog) }
        if ($WorldEdPath) { $args += @('-path', $WorldEdPath) }
    }

    if ($PassThrough) {
        $args += $PassThrough
    }

    return ,$args
}

function Invoke-BuildCmd {
    param(
        [Parameter(Mandatory = $true)]
        [string]$ProjectName,

        [Parameter(Mandatory = $true)]
        [string]$ProjectDir
    )

    $buildCmd = Join-Path $ProjectDir 'build.cmd'
    if (-not (Test-Path $buildCmd)) {
        throw "Missing build script: $buildCmd"
    }

    $buildArgs = Get-BuildArgs -ProjectName $ProjectName

    Push-Location $ProjectDir
    try {
        & $buildCmd @buildArgs
        if ($LASTEXITCODE -ne 0) {
            throw "Build failed in $ProjectDir with exit code $LASTEXITCODE"
        }
    }
    finally {
        Pop-Location
    }
}

function Copy-Directory {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Source,

        [Parameter(Mandatory = $true)]
        [string]$Destination
    )

    if (-not (Test-Path $Source)) {
        throw "Source directory not found: $Source"
    }

    New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    robocopy $Source $Destination /E /R:2 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) {
        throw "Robocopy failed ($LASTEXITCODE): $Source -> $Destination"
    }
}

if ($LogDir) {
    New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
    if (-not $TileZedLog) {
        $TileZedLog = Join-Path $LogDir 'tilezed-build.log'
    }
    if (-not $WorldEdLog) {
        $WorldEdLog = Join-Path $LogDir 'worlded-build.log'
    }
}

if (-not $SkipBuild) {
    Write-Host '[1/6] Building tiled via tiled/build.cmd...'
    Invoke-BuildCmd -ProjectName 'TileZed' -ProjectDir $tiledDir

    Write-Host '[2/6] Building pzworlded via pzworlded/build.cmd...'
    Invoke-BuildCmd -ProjectName 'WorldEd' -ProjectDir $worldedDir
}
else {
    Write-Host '[1/6] Build step skipped (-skipbuild).'
    Write-Host '[2/6] Build step skipped (-skipbuild).'
}

if ($SkipRelease) {
    Write-Host '[3/6] Release staging skipped (-skiprelease).'
    Write-Host '[4/6] Release staging skipped (-skiprelease).'
    Write-Host '[5/6] Release staging skipped (-skiprelease).'
    Write-Host '[6/6] Release staging skipped (-skiprelease).'
    Write-Host 'Build flow completed.'
    exit 0
}

Write-Host '[3/6] Cleaning release folder...'
if (Test-Path $releaseDir) {
    Remove-Item -Recurse -Force $releaseDir
}
New-Item -ItemType Directory -Path $releaseDir -Force | Out-Null

Write-Host '[4/6] Copying tiled/.build to release/TileZed...'
$tilezedOutput = if ($TileZedPath) { $TileZedPath } else { Join-Path $tiledDir '.build' }
Copy-Directory -Source $tilezedOutput -Destination (Join-Path $releaseDir 'TileZed')

Write-Host '[5/6] Copying pzworlded/.build to release/WorldEd...'
$worldedOutput = if ($WorldEdPath) { $WorldEdPath } else { Join-Path $worldedDir '.build' }
Copy-Directory -Source $worldedOutput -Destination (Join-Path $releaseDir 'WorldEd')

Write-Host '[6/6] Copying shared assets to release...'
Copy-Directory -Source (Join-Path $sharedDir 'Tiles') -Destination (Join-Path $releaseDir 'Tiles')
Copy-Directory -Source (Join-Path $sharedDir '.editordata') -Destination (Join-Path $releaseDir '.editordata')

Write-Host 'Build and release copy completed successfully.'
