$source = "C:\Users\sev\.local\share\opencode\tool-output\tool_e032bc10a001bc1M5lHduy6Lh8"
$fullText = "C:\nirc-repo\nirc\nirc-full-text.md"
$overview  = "C:\nirc-repo\nirc\nirc-sections-overview.md"

# Read all lines
$lines = Get-Content -LiteralPath $source

# Step 1: Clean the full text
# - Skip header lines (1-6): raw "R.A. 8424", blank, image refs
# - Remove "> " or ">" prefix from every line
# - Remove HTML image references like ![](...)

$cleaned = @()
$inBody = $false
foreach ($line in $lines) {
    # Strip blockquote prefix
    if ($line -match '^> ?(.*)') {
        $cleanLine = $matches[1]
    } else {
        $cleanLine = $line
    }

    # Skip header cruft until we hit the first "> ---" (line 7 in source)
    # Actually just skip if it's an image reference like ![](...)
    if ($cleanLine -match '^!\[.*\]\(.*\)$' -or $cleanLine -match '^R\.A\.\s+\d+$') {
        continue
    }

    # Remove inline image references
    $cleanLine = $cleanLine -replace '!\[.*?\]\(.*?\)', ''

    # Trim trailing whitespace
    $cleanLine = $cleanLine.TrimEnd()

    # Skip leading blank lines
    if (-not $inBody) {
        if ($cleanLine -eq '' -or $cleanLine -eq '---') {
            continue
        }
        $inBody = $true
    }

    $cleaned += $cleanLine
}

# Collapse multiple consecutive blank lines into one
$final = @()
$prevBlank = $false
foreach ($line in $cleaned) {
    $isBlank = ($line -eq '')
    if ($isBlank -and $prevBlank) {
        continue
    }
    $final += $line
    $prevBlank = $isBlank
}

# Write full text
$final -join "`r`n" | Set-Content -LiteralPath $fullText -Encoding UTF8
Write-Host "Written full text: $($final.Count) lines"

# Step 2: Extract hierarchical section structure
$hierarchy = @()
$currentTitle = $null
$currentChapter = $null
$inTitleName = $false
$titleNum = $null
$titleName = $null
$inChapterName = $false
$chapterNum = $null
$chapterName = $null

foreach ($line in $final) {
    # Match TITLE pattern: "**TITLE I" followed by next line "[Name](#t1)**"
    if ($line -match '^\*{2}TITLE ([IVXLCDM]+)\*{2}') {
        # One-line title
        $titleNum = $matches[1]
        $titleName = ''
        $currentTitle = "TITLE $titleNum"
        $currentChapter = $null
        $inTitleName = $false
        $hierarchy += @{ Type = 'TITLE'; Number = $titleNum; Name = ''; Line = $line }
        continue
    }
    if ($line -match '^\*{2}TITLE ([IVXLCDM]+)\s{2,}$') {
        $titleNum = $matches[1]
        $currentTitle = "TITLE $titleNum"
        $currentChapter = $null
        $inTitleName = $true
        $titleName = ''
        continue
    }
    # Match chapter: "**Chapter I" or "**Chapter I  " (with trailing spaces)
    if ($line -match '^\*{2}Chapter ([IVXLCDM]+)\*{2}$') {
        $chapterNum = $matches[1]
        $currentChapter = "Chapter $chapterNum"
        $inChapterName = $false
        $hierarchy += @{ Type = 'CHAPTER'; Number = $chapterNum; Name = ''; Line = $line }
        continue
    }
    if ($line -match '^\*{2}Chapter ([IVXLCDM]+)\s{2,}$') {
        $chapterNum = $matches[1]
        $currentChapter = "Chapter $chapterNum"
        $inChapterName = $true
        $chapterName = ''
        continue
    }
    # Match section: "**Section 1.** ..." or "**SEC. 1.** ..."
    if ($line -match '^\*{2}(?:Section|SEC)\.?\s*(\d+[A-Za-z]?)\.\*{2}\s*(.*)') {
        $secNum = $matches[1]
        $secName = $matches[2] -replace '^- ', '' -replace '\.$', ''
        $hierarchy += @{ Type = 'SECTION'; Number = $secNum; Name = $secName.Trim(); Line = $line }
        continue
    }
    if ($line -match '^\*{2}(?:Section|SEC)\.?\s*(\d+[A-Za-z]?)\s{2,}$') {
        # Section number on its own line, name follows
        $secNum = $matches[1]
        $hierarchy += @{ Type = 'SECTION'; Number = $secNum; Name = ''; Line = $line }
        continue
    }

    # Capture title name continuation
    if ($inTitleName) {
        if ($line -match '^\[(.+?)\]\(.*\)\*{2}$') {
            $titleName = $matches[1]
            $idx = $hierarchy.Count - 1
            if ($idx -ge 0 -and $hierarchy[$idx].Type -eq 'TITLE') {
                $hierarchy[$idx].Name = $titleName
            }
            $inTitleName = $false
        } elseif ($line -match '^\*{2}$') {
            $inTitleName = $false
        }
    }

    # Capture chapter name continuation
    if ($inChapterName) {
        if ($line -match '^\[(.+?)\]\(.*\)\*{2}$') {
            $chapterName = $matches[1]
            $idx = $hierarchy.Count - 1
            if ($idx -ge 0 -and $hierarchy[$idx].Type -eq 'CHAPTER') {
                $hierarchy[$idx].Name = $chapterName
            }
            $inChapterName = $false
        } elseif ($line -match '^\*{2}$') {
            $inChapterName = $false
        }
    }
}

# Handle title name from continuation pattern: title on bold line, name on next with [](/link)**
for ($i = 0; $i -lt $final.Count - 1; $i++) {
    if ($final[$i] -match '^\*{2}TITLE ([IVXLCDM]+)\s{2,}$') {
        $tn = $matches[1]
        $nextLine = $final[$i+1]
        if ($nextLine -match '^\[(.+?)\]\(.*\)\*{2}$') {
            $nameFound = $matches[1]
            for ($j = 0; $j -lt $hierarchy.Count; $j++) {
                if ($hierarchy[$j].Type -eq 'TITLE' -and $hierarchy[$j].Number -eq $tn -and $hierarchy[$j].Name -eq '') {
                    $hierarchy[$j].Name = $nameFound
                }
            }
        }
    }
    if ($final[$i] -match '^\*{2}Chapter ([IVXLCDM]+)\s{2,}$') {
        $cn = $matches[1]
        $nextLine = $final[$i+1]
        if ($nextLine -match '^\[(.+?)\]\(.*\)\*{2}$') {
            $nameFound = $matches[1]
            for ($j = 0; $j -lt $hierarchy.Count; $j++) {
                if ($hierarchy[$j].Type -eq 'CHAPTER' -and $hierarchy[$j].Number -eq $cn -and $hierarchy[$j].Name -eq '') {
                    $hierarchy[$j].Name = $nameFound
                }
            }
        }
    }
}

# Write sections overview
$overLines = @()
$secCount = 0
foreach ($h in $hierarchy) {
    if ($h.Type -eq 'TITLE') {
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "TITLE $($h.Number)$nameStr"
    } elseif ($h.Type -eq 'CHAPTER') {
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "  Chapter $($h.Number)$nameStr"
    } elseif ($h.Type -eq 'SECTION') {
        $secCount++
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        $overLines += "    Section $($h.Number).$nameStr"
    }
}

# Add section count header
$overLines = @("# NIRC Sections Overview", "Total Sections: $secCount", "", "") + $overLines

$overLines -join "`r`n" | Set-Content -LiteralPath $overview -Encoding UTF8
Write-Host "Written overview: $secCount sections found"

# Overview summary
Write-Host "`n=== STRUCTURE OVERVIEW ==="
$curTitle = $null
foreach ($h in $hierarchy) {
    if ($h.Type -eq 'TITLE') {
        $curTitle = "TITLE $($h.Number)"
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        Write-Host "`n$curTitle$nameStr"
    } elseif ($h.Type -eq 'CHAPTER') {
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        Write-Host "  Chapter $($h.Number)$nameStr"
    } elseif ($h.Type -eq 'SECTION') {
        $nameStr = if ($h.Name) { " - $($h.Name)" } else { '' }
        Write-Host "    Section $($h.Number).$nameStr"
    }
}
