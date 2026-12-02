$p = 'index.html'
$c = [IO.File]::ReadAllText($p)
$u = [regex]::Replace($c, '\r?\n\s*<span class="what-is-card-num">\d+</span>', '')
if ($u -ne $c) {
  [IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Removed what-is-card-num spans from $p"
} else {
  Write-Error "No what-is-card-num spans found"
}
