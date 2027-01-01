# Example: ./Compare-FolderCopies.ps1 -Source ./originals -Copy ./backup
# Review only. Compares visible source files against the same relative paths.
# Files unique to the copy are outside the scope of this check.
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Source,

    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$Copy
)

$root = (Get-Item -LiteralPath $Source -ErrorAction Stop).FullName
$destination = (Get-Item -LiteralPath $Copy -ErrorAction Stop).FullName
if ($root -eq $destination) { throw 'Choose two different folders.' }

Get-ChildItem -LiteralPath $root -Recurse -File -ErrorAction Stop | ForEach-Object {
    $relative = $_.FullName.Substring($root.Length).TrimStart([IO.Path]::DirectorySeparatorChar)
    $target = Join-Path -Path $destination -ChildPath $relative
    $status = 'Missing'
    if (Test-Path -LiteralPath $target -PathType Leaf -ErrorAction Stop) {
        $original = Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256 -ErrorAction Stop
        $other = Get-FileHash -LiteralPath $target -Algorithm SHA256 -ErrorAction Stop
        $status = if ($original.Hash -eq $other.Hash) { 'Match' } else { 'Different' }
    }
    [PSCustomObject]@{ RelativePath = $relative; Status = $status }
}
