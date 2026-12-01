foreach ($f in Get-Item *.html) {
  $c = [IO.File]::ReadAllText($f.FullName)
  $u = $c.Replace('fitting out a bach or a high-rise', 'fitting out a batch or a high-rise')
  if ($u -ne $c) {
    [IO.File]::WriteAllText($f.FullName, $u, [Text.UTF8Encoding]::new($false))
    Write-Output ('Updated ' + $f.Name)
  }
}
