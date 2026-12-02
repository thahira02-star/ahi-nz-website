$p = 'chiller-maintenance.html'
$c = [IO.File]::ReadAllText($p)

$u = [regex]::new('(?s)(\.why-feature-row-card\.why-bento-wide\s*\{[^}]*?)background:\s*#F8FAFC;').Replace($c, '${1}background: #F8FAFC !important;', 1)
if ($u -eq $c) {
  $u = [regex]::new('(?s)(\.why-feature-row-card\.why-bento-wide\s*\{[^}]*?)background:\s*var\(--ahi-white\);').Replace($c, '${1}background: #F8FAFC !important;', 1)
}

$iconPat = '(?s)(<div class="why-bento-left">\s*<div class="why-row-icon-box" aria-hidden="true">\s*)<svg[^>]*>.*?</svg>(\s*</div>\s*<h3 class="why-row-title">Flexibility</h3>)'
$arrowSvg = '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="18 8 22 12 18 16"></polyline><polyline points="6 8 2 12 6 16"></polyline><line x1="2" y1="12" x2="22" y2="12"></line></svg>'

if (-not [regex]::IsMatch($u, $iconPat)) { Write-Error "Flexibility icon pattern not found"; exit 1 }
$u = [regex]::new($iconPat).Replace($u, '${1}' + $arrowSvg + '${2}', 1)

[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated Flexibility #F8FAFC fill and horizontal arrow icon in $p"
