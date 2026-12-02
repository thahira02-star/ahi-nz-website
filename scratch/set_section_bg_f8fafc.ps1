$targetFiles = @('index.html','chiller-maintenance.html','planned-hvac-maintenance.html','predictive-maintenance.html','preventative-maintenance.html')
foreach ($f in $targetFiles) {
  $c = [IO.File]::ReadAllText($f)
  $u = [regex]::Replace($c, '(--ahi-neutral-bg:\s*)#F5F7FA;', '${1}#F8FAFC;', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  $u = [regex]::Replace($u, '(?s)(\.(?:section-how-it-works|section-pdm-equipment)\s*\{[^}]*?background(?:-color)?:\s*)#F5F7FA;', '${1}#F8FAFC;', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  if ($u -ne $c) {
    [IO.File]::WriteAllText($f, $u, [Text.UTF8Encoding]::new($false))
    Write-Output "Updated light-blue section bg to #F8FAFC in $f"
  }
}
