# Example: ./Get-DateRenamePlan.ps1 -Directory ./photos
# Propose names using the last modified time. No files are moved or renamed.
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Directory
)

$used = @{}
$files = Get-ChildItem -LiteralPath $Directory -File -ErrorAction Stop |
    Sort-Object LastWriteTime, Name
foreach ($file in $files) {
    $stem = $file.LastWriteTime.ToString('yyyyMMdd_HHmmss')
    $counter = 0
    do {
        $counter++
        $name = '{0}_{1:000}{2}' -f $stem, $counter, $file.Extension
        $full = Join-Path $file.DirectoryName $name
    } while ($used.ContainsKey($name) -or (Test-Path -LiteralPath $full -ErrorAction Stop))
    $used[$name] = $true
    [PSCustomObject]@{ CurrentName = $file.Name; ProposedName = $name }
}
