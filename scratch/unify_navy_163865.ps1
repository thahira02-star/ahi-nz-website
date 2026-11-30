$files = Get-Item *.html,scratch\apply_responsive.ps1
foreach ($f in $files) {
  $c = [IO.File]::ReadAllText($f.FullName)
  $updated = $c
  # Hover states to official Hover 3 (#22456E)
  $updated = [regex]::Replace($updated, '(?i)(:hover\s*\{[^}]*?)#(?:0F284A|0E294B|0F2A4A)\b', '${1}#22456E')
  $updated = [regex]::Replace($updated, '#0F2A4A\b', '#22456E', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  # Remaining navy variants to official Primary (#163865)
  $updated = [regex]::Replace($updated, '#(?:12335C|123C69|103359|16467A|0E294B|0F284A)\b', '#163865', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  # Pure #000000 in CSS (not inside SVG flag <rect>) -> #0D0D0D
  $updated = [regex]::Replace($updated, '(?i)(background-color:\s*)#000000\b', '${1}#0D0D0D')
  # Neutral light surface (#F8FAFC -> official #F5F7FA)
  $updated = [regex]::Replace($updated, '#F8FAFC\b', '#F5F7FA', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  if ($updated -ne $c) {
    [IO.File]::WriteAllText($f.FullName, $updated, [Text.UTF8Encoding]::new($false))
    Write-Output "Updated $($f.Name)"
  }
}
