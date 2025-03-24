param (
    [string]$Haystack = "_Sidebar",
    [string]$Pattern = "",
    [switch]$Help
)

if ($Help) {
    Write-Output "Usage: .\_find-unlinked-wiki-files.ps1 [-Haystack <File>] [-Pattern <Prefix>] [-Help]"
    Write-Output "  -Haystack : .md file to search links in (default: _Sidebar)"
    Write-Output "  -Pattern  : optional prefix to filter unlinked files (e.g., KB-PS)"
    Write-Output "  -Help     : show this help message"
    exit 0
}

# Ensure .md extension
if (-not $Haystack.EndsWith(".md")) {
    $Haystack += ".md"
}

# Validate haystack file
if (-not (Test-Path $Haystack)) {
    Write-Error "File '$Haystack' not found."
    exit 1
}

$haystackContent = Get-Content $Haystack -Raw

# Get all .md files except the haystack
$allMdFiles = Get-ChildItem -File -Filter "*.md" | Where-Object { $_.Name -ne $Haystack }
$totalCount = $allMdFiles.Count
$unlinkedFiles = @()

foreach ($file in $allMdFiles) {
    $nameWithoutExt = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
    if ($haystackContent -notmatch [regex]::Escape("./$nameWithoutExt")) {
        $unlinkedFiles += $file
    }
}

# Optional name pattern filter
if ($Pattern -ne "") {
    $unlinkedFiles = $unlinkedFiles | Where-Object { $_.Name -like "$Pattern*" }
}

# Output unlinked files
$unlinkedFiles | ForEach-Object { Write-Output $_.Name }

# Summary
Write-Output "`nUnlinked: $($unlinkedFiles.Count) / $totalCount"

# Always show help hint
Write-Output "`n(Use -Help for usage info)"
