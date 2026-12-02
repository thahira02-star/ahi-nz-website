$p = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($p)
$u = [regex]::Replace($c, '(?s)(\.add-benefit-heading-light\s*\{[^}]*?)font-size:\s*24px;', '${1}font-size: 19px;')
$u = [regex]::Replace($u, '(?s)(\.add-benefit-heading-navy\s*\{[^}]*?)font-size:\s*24px;', '${1}font-size: 19px;')
if ($u -ne $c) {
  [IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated add-benefit-heading font-size to 19px in $p"
} else {
  Write-Error "Pattern not matched"
}
