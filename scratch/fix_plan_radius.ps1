$p = 'chiller-maintenance.html'
$c = [IO.File]::ReadAllText($p)
$u = [regex]::Replace($c, '(?s)(\.plan-card\s*\{[^}]*?)border-radius:\s*var\(--radius-sm\);', '${1}border-radius: 12px;')
if ($u -ne $c) {
  [IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated .plan-card border-radius in $p"
} else {
  Write-Error "Pattern not matched"
}
