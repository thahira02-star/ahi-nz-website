$dstPath = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($dstPath)

$focusPattern = '(?s)<section class="section-industry-focus" aria-labelledby="industry-focus-title">.*?</section>'
$mFocus = [regex]::Match($c, $focusPattern)
if (-not $mFocus.Success) { Write-Error "section-industry-focus not found"; exit 1 }
$focusBlock = $mFocus.Value

# Remove from old location (including trailing newline if any)
$c = [regex]::Replace($c, $focusPattern + '\r?\n?', '', 1)

# Replace section-planned-industries with focusBlock
$oldIndPattern = '(?s)<section class="section-planned-industries" id="industries-we-support" aria-labelledby="planned-industries-title">.*?</section>'
if (-not [regex]::IsMatch($c, $oldIndPattern)) { Write-Error "section-planned-industries not found"; exit 1 }
$c = [regex]::Replace($c, $oldIndPattern, $focusBlock, 1)

[IO.File]::WriteAllText($dstPath, $c, [Text.UTF8Encoding]::new($false))
Write-Output "Replaced section-planned-industries with section-industry-focus in $dstPath"
