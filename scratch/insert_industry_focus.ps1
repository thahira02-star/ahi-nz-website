$srcLines = [IO.File]::ReadAllLines('predictive-maintenance.html')
# Lines 5917..6152 (0-indexed: 5916..6151)
$block = ($srcLines[5916..6151] -join "`r`n") -replace '#request-repair', '#request-service'

$dstPath = 'planned-hvac-maintenance.html'
$dst = [IO.File]::ReadAllText($dstPath)
$marker = "<!-- ==========================================================================`r`n         SECTION · ONE APPROACH, TUNED TO YOUR BUILDING (INDUSTRIES APPLIED)`r`n         Interactive Tabs with Full Width Card & Visual`r`n         ========================================================================== -->"
if ($dst.Contains($marker)) {
  $dst = $dst.Replace($marker, $marker + "`r`n" + $block)
  [IO.File]::WriteAllText($dstPath, $dst, [Text.UTF8Encoding]::new($false))
  Write-Output "Inserted section-industry-focus into $dstPath"
} else {
  Write-Error "Marker not found in $dstPath"
}
