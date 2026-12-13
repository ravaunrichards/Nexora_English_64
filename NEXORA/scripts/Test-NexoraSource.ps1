[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$MediaRoot
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $MediaRoot -PathType Container)) {
    throw "Media root does not exist or is not a directory: $MediaRoot"
}

$root = (Resolve-Path -LiteralPath $MediaRoot).Path
$requiredBootFiles = @(
    'bootmgr',
    'bootmgr.efi',
    'setup.exe',
    'boot\boot.sdi',
    'boot\bcd',
    'efi\boot\bootx64.efi'
)

$results = [System.Collections.Generic.List[object]]::new()

foreach ($relativePath in $requiredBootFiles) {
    $fullPath = Join-Path $root $relativePath
    $results.Add([pscustomobject]@{
        Category = 'BootAndSetup'
        Path     = $relativePath
        Present  = Test-Path -LiteralPath $fullPath -PathType Leaf
    })
}

$imageCandidates = @(
    'sources\boot.wim',
    'sources\install.wim',
    'sources\install.esd'
)

foreach ($relativePath in $imageCandidates) {
    $fullPath = Join-Path $root $relativePath
    $results.Add([pscustomobject]@{
        Category = 'WindowsImage'
        Path     = $relativePath
        Present  = Test-Path -LiteralPath $fullPath -PathType Leaf
    })
}

$splitImages = @(Get-ChildItem -LiteralPath (Join-Path $root 'sources') -Filter 'install*.swm' -File -ErrorAction SilentlyContinue)
$results.Add([pscustomobject]@{
    Category = 'WindowsImage'
    Path     = 'sources\install*.swm'
    Present  = ($splitImages.Count -gt 0)
})

$results | Format-Table -AutoSize

$missingBoot = @($results | Where-Object { $_.Category -eq 'BootAndSetup' -and -not $_.Present })
$hasBootImage = @($results | Where-Object { $_.Path -eq 'sources\boot.wim' -and $_.Present }).Count -gt 0
$hasInstallImage = @($results | Where-Object {
    $_.Path -in @('sources\install.wim', 'sources\install.esd', 'sources\install*.swm') -and $_.Present
}).Count -gt 0

Write-Host ''
if ($missingBoot.Count -gt 0) {
    Write-Warning "Missing $($missingBoot.Count) required boot/setup file(s)."
}
if (-not $hasBootImage) {
    Write-Warning 'sources\boot.wim is missing.'
}
if (-not $hasInstallImage) {
    Write-Warning 'No install.wim, install.esd, or split install*.swm image set was found.'
}

if ($missingBoot.Count -eq 0 -and $hasBootImage -and $hasInstallImage) {
    Write-Host 'Structural source check passed. This does not prove image integrity, licensing, signature validity, or successful installation.' -ForegroundColor Green
    exit 0
}

Write-Warning 'Structural source check did not pass. This script is read-only and has not modified the media.'
exit 2
