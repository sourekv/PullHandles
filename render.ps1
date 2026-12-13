# Renders the STL files (100, 125 and 150 mm handles) into output\.
$ErrorActionPreference = 'Stop'
$openscad = 'C:\Program Files\OpenSCAD\openscad.com'
$out = Join-Path $PSScriptRoot 'output'
New-Item -ItemType Directory -Force $out | Out-Null

foreach ($spacing in 80, 105, 130) {
    $stl = Join-Path $out ("pull_handle_{0}.stl" -f ($spacing + 20))
    & $openscad -o $stl -D "spacing=$spacing" (Join-Path $PSScriptRoot 'pull_handle.scad')
    if ($LASTEXITCODE -ne 0) { throw "OpenSCAD failed for spacing $spacing" }
}

$lib = Join-Path $PSScriptRoot '..\OpenscadPrintLib'
$libCommit = git -C $lib rev-parse HEAD
$libDirty = if (git -C $lib status --porcelain -- holes) { ' (uncommitted changes)' } else { '' }
Set-Content (Join-Path $out 'library_version.txt') "OpenscadPrintLib $libCommit$libDirty"
