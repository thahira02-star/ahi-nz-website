$p = 'chiller-maintenance.html'
$c = [IO.File]::ReadAllText($p)
$u = [regex]::new('(?s)(\.why-feature-row-card\.why-bento-wide\s*\{[^}]*?)background:\s*var\(--ahi-white\);').Replace($c, '${1}background: #F8FAFC;', 1)
if ($u -ne $c) {
  [IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated .why-bento-wide background to #F8FAFC in $p"
} else {
  Write-Error "Pattern not matched"
}
