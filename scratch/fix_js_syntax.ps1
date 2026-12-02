$files = @('index.html','chiller-maintenance.html','planned-hvac-maintenance.html','predictive-maintenance.html','preventative-maintenance.html')
$pat = '(?s)startIndustryLoop\(\);\s*(?:(?://[^\r\n]*\r?\n|\s)*tab\.addEventListener\([^\}]+\}\);\s*)+\}\);'

foreach ($f in $files) {
  $c = [IO.File]::ReadAllText($f)
  if (-not [regex]::IsMatch($c, $pat)) {
    Write-Error "Stray tab.addEventListener block not found in $f"
    exit 1
  }
  $u = [regex]::new($pat).Replace($c, 'startIndustryLoop();', 1)
  [IO.File]::WriteAllText($f, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Fixed JS syntax error in $f"
}
