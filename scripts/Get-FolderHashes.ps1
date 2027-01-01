# Example: ./Get-FolderHashes.ps1 -Directory ./photos
# Returns objects so the caller can optionally pipe them to Export-Csv.
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Directory
)

$files = Get-ChildItem -LiteralPath $Directory -File -ErrorAction Stop
foreach ($file in $files) {
    $hash = Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256 -ErrorAction Stop
    [PSCustomObject]@{
        FileName = $file.Name
        Hash     = $hash.Hash
    }
}
