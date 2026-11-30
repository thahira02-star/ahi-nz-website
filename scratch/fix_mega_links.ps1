foreach ($f in Get-Item *.html) {
  $c = [IO.File]::ReadAllText($f.FullName)
  $u = $c.Replace('mega-subitem-link current-page', 'mega-subitem-link')
  if ($u -ne $c) {
    [IO.File]::WriteAllText($f.FullName, $u, [Text.UTF8Encoding]::new($false))
    Write-Output ('Updated ' + $f.Name)
  }
}
