$source = "C:\nirc-repo\nirc\nirc-full-text.md"
$overview = "C:\nirc-repo\nirc\nirc-sections-overview.md"
$lines = Get-Content -LiteralPath $source

$hierarchy = @()
$i = 0
while ($i -lt $lines.Count) {
    $line = $lines[$i]

    # Match: **TITLE I  (possibly with trailing spaces) followed by [Name](#t1)** on next line
    if ($line -match '^\*\*TITLE ([IVXLCDM]+)\s*$') {
        $num = $matches[1]
        $name = ''
        if ($i + 1 -lt $lines.Count -and $lines[$i+1] -match '^\[(.+?)\]\(.*\)\*\*$') {
            $name = $lines[$i+1] -replace '^\[(.+?)\]\(.*\)\*\*$', '$1'
            $i++
        }
        $hierarchy += @{ Type = 'TITLE'; Number = $num; Name = $name }
        $i++
        continue
    }

    # Match: **Chapter I  (possibly with trailing spaces) followed by [Name](#tXcY)** on next line
    if ($line -match '^\*\*Chapter ([IVXLCDM]+)\s*$') {
        $num = $matches[1]
        $name = ''
        if ($i + 1 -lt $lines.Count -and $lines[$i+1] -match '^\[(.+?)\]\(.*\)\*\*$') {
            $name = $lines[$i+1] -replace '^\[(.+?)\]\(.*\)\*\*$', '$1'
            $i++
        }
        $hierarchy += @{ Type = 'CHAPTER'; Number = $num; Name = $name }
        $i++
        continue
    }

    # Match: **Section N.** ... or **SEC. N.** ...
    if ($line -match '^\*\*(?:Section|SEC)\.?\s*(\d+[A-Za-z]?)\.\*\*\s*(.*)') {
        $num = $matches[1]
        $name = $matches[2] -replace '^\*', '' -replace '\.$', '' -replace '^- ', ''
        $name = $name.Trim()
        $hierarchy += @{ Type = 'SECTION'; Number = $num; Name = $name }
        $i++
        continue
    }

    # Match: **SEC. N** with no closing on same line
    if ($line -match '^\*\*SEC\.?\s*(\d+[A-Za-z]?)\s*\*\*$') {
        $num = $matches[1]
        $hierarchy += @{ Type = 'SECTION'; Number = $num; Name = '' }
        $i++
        continue
    }

    $i++
}

# Write overview
$overLines = @()
$overLines += "# NIRC Sections Overview"
$overLines += ""

$secCount = 0
$titleCount = 0
$chapterCount = 0
foreach ($h in $hierarchy) {
    if ($h.Type -eq 'TITLE') {
        $titleCount++
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "TITLE $($h.Number)$nameStr"
    } elseif ($h.Type -eq 'CHAPTER') {
        $chapterCount++
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "  Chapter $($h.Number)$nameStr"
    } elseif ($h.Type -eq 'SECTION') {
        $secCount++
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "    Section $($h.Number).$nameStr"
    }
}

$overLines = @("# NIRC Sections Overview", "Total Sections: $secCount", "") + $overLines[1..($overLines.Count-1)]

$overLines -join "`r`n" | Set-Content -LiteralPath $overview -Encoding UTF8

Write-Host "=== NIRC STRUCTURE ==="
Write-Host "Titles: $titleCount, Chapters: $chapterCount, Sections: $secCount"
Write-Host "`n---"
foreach ($h in $hierarchy) {
    if ($h.Type -eq 'TITLE') {
        Write-Host "`nTITLE $($h.Number)$(if($h.Name){' - '+$h.Name})"
    } elseif ($h.Type -eq 'CHAPTER') {
        Write-Host "  Chapter $($h.Number)$(if($h.Name){' - '+$h.Name})"
    } elseif ($h.Type -eq 'SECTION') {
        Write-Host "    Section $($h.Number).$(if($h.Name){' - '+$h.Name})"
    }
}
