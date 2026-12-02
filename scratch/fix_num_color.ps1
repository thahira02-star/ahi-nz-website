$p = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($p)
$u = [regex]::Replace($c, '(?s)(\.planned-check-icon\s*\{[^}]*?)color:\s*#64748B;', '${1}color: #163865;')
if ($u -ne $c) {
  [IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated .planned-check-icon color in $p"
} else {
  Write-Error "Pattern not matched"
}
