foreach ($f in Get-Item *.html) {
  $lines = [IO.File]::ReadAllLines($f.FullName)
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '#0F172A') {
      $start = [Math]::Max(0, $i - 6)
      $ctx = ($lines[$start..$i] | Where-Object { $_ -match '\{|--ahi-text-heading|#0F172A' }) -join ' | '
      Write-Output "$($f.Name):$($i+1) => $ctx"
    }
  }
}
