# Example: ./Get-FileInventory.ps1 -Directory ./archive | Export-Csv ./inventory.csv -NoTypeInformation
# Keep the report outside the scanned folder.
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Directory
)

Get-ChildItem -LiteralPath $Directory -Recurse -File -ErrorAction Stop |
    Select-Object FullName, Length, LastWriteTimeUtc
