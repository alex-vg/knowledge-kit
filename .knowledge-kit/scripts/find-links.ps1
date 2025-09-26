param(
    [Parameter(Mandatory = $true)]
    [string]$TargetFile,
    [switch]$IncludePlainPaths
)

# Determine repository root (this script lives in .knowledge-kit/scripts)
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$repoRoot  = Split-Path -Parent (Split-Path -Parent $scriptDir)

# Normalize target (support ./README.md, .\README.md, /README.md, \README.md)
$normalizedTarget = $TargetFile -replace '^[\.\\/]+', ''
$targetAbs = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $normalizedTarget))

if (-not (Test-Path -LiteralPath $targetAbs -PathType Leaf)) {
    Write-Error "Target file not found at repository root: $targetAbs"
    exit 1
}

# Regex to match markdown links: [text](path)
$mdLinkPattern = '\[[^\]]*\]\(([^)]+)\)'

function Resolve-LinkTarget {
    param(
        [string]$Link,
        [string]$BaseDir,
        [string]$RootDir
    )
    # Skip external links (scheme:)
    if ($Link -match '^[a-zA-Z][a-zA-Z0-9+\-.]*:') { return $null }

    $p = $Link.Trim()
    # Strip angle brackets and quotes if present
    if ($p.StartsWith('<') -and $p.EndsWith('>')) { $p = $p.Substring(1, $p.Length - 2) }
    $p = $p.Trim('"', "'")
    # Remove anchors (#...) and queries (?...)
    $p = ($p -split '#', 2)[0]
    $p = ($p -split '\?', 2)[0]
    # Remove optional title: Markdown allows [text](path "title")
    # After trimming anchors/queries, the path comes first, then optional whitespace + title
    if ($p -match '\s+') { $p = ($p -split '\s+', 2)[0] }
    if ([string]::IsNullOrWhiteSpace($p)) { return $null }

    # Normalize slashes for Windows resolution
    $pWin = $p -replace '/', '\\'

    try {
        if ($pWin.StartsWith('\\')) {
            # Root-relative path within repo
            $abs = Join-Path $RootDir ($pWin.TrimStart('\\'))
        }
        else {
            # Resolve relative to the file's directory
            $abs = [System.IO.Path]::GetFullPath((Join-Path $BaseDir $pWin))
        }
        return $abs
    }
    catch {
        return $null
    }
}

function Get-RelativePath {
    param(
        [string]$FromDir,
        [string]$ToPath
    )
    try {
        $fromUri = [Uri]((($FromDir.TrimEnd([System.IO.Path]::DirectorySeparatorChar)) + [System.IO.Path]::DirectorySeparatorChar))
        $toUri   = [Uri]$ToPath
        return $fromUri.MakeRelativeUri($toUri).ToString() # forward slashes
    } catch { return $null }
}

function Get-PlainPathVariants {
    param(
        [string]$BaseDir,
        [string]$TargetAbs,
        [string]$RootDir
    )
    $variants = New-Object System.Collections.Generic.List[string]
    $fileName = [System.IO.Path]::GetFileName($TargetAbs)

    # Filename-only and simple prefixes
    $variants.Add($fileName)
    $variants.Add("./$fileName")
    $variants.Add(".\\$fileName")
    $variants.Add("/$fileName")
    $variants.Add("\$fileName")

    # Absolute paths
    $variants.Add($TargetAbs)
    $targetAbsFwd = $TargetAbs.Replace('\','/')
    $variants.Add($targetAbsFwd)

    # Relative from file's directory
    $relFromBase = Get-RelativePath -FromDir $BaseDir -ToPath $TargetAbs
    if ($relFromBase) {
        $variants.Add($relFromBase)
        $relFromBaseBack = $relFromBase.Replace('/','\')
        $variants.Add($relFromBaseBack)
        if (-not ($relFromBase.StartsWith('./') -or $relFromBase.StartsWith('../') -or $relFromBase.StartsWith('/'))) {
            $variants.Add("./$relFromBase")
            $variants.Add(".\\" + $relFromBaseBack)
        }
    }

    # Relative from repo root (root-anchored variants)
    $relFromRoot = Get-RelativePath -FromDir $RootDir -ToPath $TargetAbs
    if ($relFromRoot) {
        $variants.Add($relFromRoot)
        $relFromRootBack = $relFromRoot.Replace('/','\')
        $variants.Add($relFromRootBack)
        $relFromRootNoLead = $relFromRoot.TrimStart('/')
        $variants.Add("/" + $relFromRootNoLead)
        $variants.Add("\\" + $relFromRootNoLead.Replace('/','\'))
    }

    # Deduplicate and return
    return $variants | Select-Object -Unique
}

# Collect findings as objects: @{ path = 'relative/path.md'; line = <number> }
$results = @()

Get-ChildItem -Path $repoRoot -Filter *.md -Recurse -File | ForEach-Object {
    $filePath = $_.FullName
    $baseDir  = Split-Path -Parent $filePath
    $lines    = Get-Content -Path $filePath
    $plainVariants = $null
    $plainRegexes  = $null
    if ($IncludePlainPaths) {
        $plainVariants = Get-PlainPathVariants -BaseDir $baseDir -TargetAbs $targetAbs -RootDir $repoRoot
        # Pre-escape for regex matching
        $plainRegexes = @()
        foreach ($v in $plainVariants) { $plainRegexes += [regex]::Escape($v) }
    }

    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        $matches = [regex]::Matches($line, $mdLinkPattern)
        $matched = $false
        foreach ($m in $matches) {
            $linkTargetRaw = $m.Groups[1].Value
            $resolved = Resolve-LinkTarget -Link $linkTargetRaw -BaseDir $baseDir -RootDir $repoRoot
            if ($null -ne $resolved) {
                # Compare absolute paths case-insensitively
                try { $resolved = [System.IO.Path]::GetFullPath($resolved) } catch {}
                if ($resolved -ieq $targetAbs) {
                    # Compute path relative to repo root, normalize to forward slashes
                    $uriRoot = [Uri]((($repoRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar)) + [System.IO.Path]::DirectorySeparatorChar))
                    $uriFile = [Uri]$filePath
                    $relUri  = $uriRoot.MakeRelativeUri($uriFile).ToString()
                    $relPath = $relUri -replace '%20', ' '
                    $relPath = $relPath -replace '\\', '/'

                    $results += @{ path = $relPath; line = ($i + 1) }
                    $matched = $true
                    break
                }
            }
        }
        if (-not $matched -and $IncludePlainPaths -and $plainRegexes) {
            foreach ($rx in $plainRegexes) {
                if ($line -match $rx) {
                    $uriRoot = [Uri](((($repoRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar)) + [System.IO.Path]::DirectorySeparatorChar)))
                    $uriFile = [Uri]$filePath
                    $relUri  = $uriRoot.MakeRelativeUri($uriFile).ToString()
                    $relPath = $relUri -replace '%20', ' '
                    $relPath = $relPath -replace '\\', '/'

                    $results += @{ path = $relPath; line = ($i + 1) }
                    break
                }
            }
        }
    }
}

# Output JSON array of objects (ensure [] when empty)
if ($results -and $results.Count -gt 0) {
    $results | ConvertTo-Json -Compress
} else {
    '[]'
}
