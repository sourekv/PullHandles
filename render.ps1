# Renders the STL files (100, 125 and 150 mm handles) into output\, by default for
# 3.5 mm wood screws (head 7 mm). Other sizes: .\render.ps1 -Screw 4,5
# Flat seat under the head instead of a countersink: .\render.ps1 -Flat
# Takes about 5 minutes per screw size.
param([string[]]$Screw = '3.5', [switch]$Flat)
$ErrorActionPreference = 'Stop'
$openscad = 'C:\Program Files\OpenSCAD\openscad.com'
$out = Join-Path $PSScriptRoot 'output'
New-Item -ItemType Directory -Force $out | Out-Null

# spacing = distance between the screws, gap = room between door and grip,
# pitch = finger groove spacing
$sizes = @{ spacing = 80; gap = 23; pitch = 18 }, @{ spacing = 105; gap = 27; pitch = 18 }, @{ spacing = 130; gap = 31; pitch = 21 }

foreach ($d in $Screw) {
    foreach ($size in $sizes) {
        $spacing = $size.spacing
        $stl = Join-Path $out ("pull_handle_{0}_screw{1}.stl" -f ($spacing + 20), $d)
        if ($Flat) { $stl = $stl -replace '\.stl$', '_flat.stl' }
        & $openscad -o $stl -D "spacing=$spacing" -D "gap=$($size.gap)" -D "groove_pitch=$($size.pitch)" -D "screw_d=$d" -D "countersunk=$(if ($Flat) { 'false' } else { 'true' })" (Join-Path $PSScriptRoot 'pull_handle.scad')
        if ($LASTEXITCODE -ne 0) { throw "OpenSCAD failed for spacing $spacing, screw $d" }
    }
}

$lib = Join-Path $PSScriptRoot '..\OpenscadPrintLib'
$libCommit = git -C $lib rev-parse HEAD
$libDirty = if (git -C $lib status --porcelain -- holes) { ' (uncommitted changes)' } else { '' }
Set-Content (Join-Path $out 'library_version.txt') "OpenscadPrintLib $libCommit$libDirty"
