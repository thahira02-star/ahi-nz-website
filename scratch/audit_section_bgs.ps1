foreach ($f in Get-Item *.html) {
  $lines = [IO.File]::ReadAllLines($f.FullName)
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '^\s*\.(section-[a-z0-9-]+|[a-z0-9-]+-sec|pillar-sec|equip-maintained-sec)\s*[,{]') {
      $block = ($lines[$i..([Math]::Min($i+12, $lines.Count-1))] -join ' ')
      if ($block -match 'background(?:-color)?:\s*([^;]+);') {
        $bg = $Matches[1].Trim()
        if ($bg -notmatch '#FFFFFF|var\(--ahi-white\)|transparent') {
          Write-Output "$($f.Name):$($i+1) | $($lines[$i].Trim()) => $bg"
        }
      }
    }
  }
}
