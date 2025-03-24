param (
    [string]$Pattern = "Rule-Documentation",
    [switch]$Help
)

if ($Help) {
    Write-Output "Usage: .\build-wiki-links.ps1 [-Pattern <prefix>] [-Help]"
    Write-Output "  -Pattern : optional filename prefix to match (default: Rule-Documentation)"
    Write-Output "  -Help    : show this help message"
    exit 0
}

# Get matching files
$files = Get-ChildItem -File -Filter "$Pattern*.md"

foreach ($file in $files) {
    $content = Get-Content $file.FullName

    # Find the first H1 heading
    $heading = $content | Where-Object { $_ -match '^# ' } | Select-Object -First 1
    if (-not $heading) { continue }

    # Remove '#', markdown formatting, trim
    $headingText = $heading -replace '^# ', ''
    $headingText = $headingText -replace '\*\*|\*|__|_', ''
    $headingText = $headingText.Trim()

    $nameWithoutExt = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)

    Write-Output "- [$headingText](./$nameWithoutExt)"
}

# Always show help hint
Write-Output "`n(Use -Help for usage info)"
