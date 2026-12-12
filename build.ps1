#Requires -Version 5.1
<#
.SYNOPSIS
    Builds xz2c-volte.zip from the magisk-volte-mcfg module folder.

.DESCRIPTION
    Creates a Magisk-installable zip with forward-slash entry names and
    Unix permission bits (0100644 files, 0100755 scripts/update-binary).
#>
param(
    [string]$Source = (Join-Path $PSScriptRoot 'magisk-volte-mcfg'),
    [string]$Output = (Join-Path $PSScriptRoot 'xz2c-volte.zip')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
    throw "Module folder not found: $Source"
}

if (Test-Path -LiteralPath $Output) {
    Remove-Item -LiteralPath $Output -Force
}

function Set-UnixMode {
    param($Entry, [int]$Mode)
    # ZIP stores the Unix mode in the high 16 bits of the external attributes.
    $value = [int64]$Mode * 65536
    if ($value -gt 0x7FFFFFFF) { $value -= 0x100000000 }
    $Entry.ExternalAttributes = [int]$value
}

$zip = [System.IO.Compression.ZipFile]::Open(
    $Output,
    [System.IO.Compression.ZipArchiveMode]::Create
)

try {
    foreach ($file in Get-ChildItem -LiteralPath $Source -Recurse -File | Sort-Object FullName) {
        $relative = $file.FullName.Substring($Source.Length).TrimStart('\', '/').Replace('\', '/')
        $entry = $zip.CreateEntry($relative, [System.IO.Compression.CompressionLevel]::Optimal)
        $entry.LastWriteTime = $file.LastWriteTime

        if ($relative -eq 'META-INF/com/google/android/update-binary' -or $relative -match '\.sh$') {
            Set-UnixMode $entry 0x81ED   # 0100755
        } else {
            Set-UnixMode $entry 0x81A4   # 0100644
        }

        $srcStream = [System.IO.File]::OpenRead($file.FullName)
        try {
            $dstStream = $entry.Open()
            try {
                $srcStream.CopyTo($dstStream)
            } finally {
                $dstStream.Dispose()
            }
        } finally {
            $srcStream.Dispose()
        }
    }
} finally {
    $zip.Dispose()
}

Write-Host "Built $Output"
Get-Item -LiteralPath $Output | Format-List FullName, Length, LastWriteTime
