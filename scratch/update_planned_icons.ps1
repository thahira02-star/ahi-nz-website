$p = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($p)
$c = $c -replace '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>', '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path><path d="m9 12 2 2 4-4"></path>'
$c = $c -replace '<path d="M22 11\.08V12a10 10 0 1 1-5\.93-9\.14"></path>\s*<polyline points="22 4 12 14\.01 9 11\.01"></polyline>', '<circle cx="12" cy="12" r="10"></circle><path d="m9 12 2 2 4-4"></path>'
$c = $c -replace '<line x1="12" y1="1" x2="12" y2="23"></line>\s*<path d="M17 5H9\.5a3\.5 3\.5 0 0 0 0 7h5a3\.5 3\.5 0 0 1 0 7H6"></path>', '<circle cx="12" cy="12" r="10"></circle><path d="M16 8h-6a2 2 0 1 0 0 4h4a2 2 0 1 1 0 4H8"></path><path d="M12 18V6"></path>'
$c = $c -replace '<polyline points="1 4 1 10 7 10"></polyline>\s*<path d="M3\.51 15a9 9 0 1 0 2\.13-9\.36L1 10"></path>', '<path d="M3 12a9 9 0 1 0 9-9 9.75 9.75 0 0 0-6.74 2.74L3 8"></path><path d="M3 3v5h5"></path><path d="M12 7v5l4 2"></path>'
$c = $c -replace '<rect x="3" y="3" width="7" height="7"></rect>\s*<rect x="14" y="3" width="7" height="7"></rect>\s*<rect x="14" y="14" width="7" height="7"></rect>\s*<rect x="3" y="14" width="7" height="7"></rect>', '<rect width="7" height="7" x="3" y="3" rx="1.5"></rect><rect width="7" height="7" x="14" y="3" rx="1.5"></rect><rect width="7" height="7" x="14" y="14" rx="1.5"></rect><rect width="7" height="7" x="3" y="14" rx="1.5"></rect>'
[IO.File]::WriteAllText($p, $c, [Text.UTF8Encoding]::new($false))
Write-Output "Updated $p"
