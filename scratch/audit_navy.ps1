$files = Get-Item *.html,scratch\apply_responsive.ps1
$pat = '#(?:002B5C|003B71|004B87|0A2540|0F2744|102B4E|102F58|123663|13335E|1E3A5F|1E3A8A|0B2545|0D2B4E|15315B|183B6B|003366|004080)\b'
$files | ForEach-Object {
  $f = $_.Name
  Select-String -Path $_.FullName -Pattern $pat -AllMatches | ForEach-Object {
    foreach ($m in $_.Matches) {
      [pscustomobject]@{ File = $f; Hex = $m.Value.ToUpper(); Line = $_.LineNumber }
    }
  }
} | Group-Object Hex | Sort-Object Count -Descending | Format-Table Count,Name -AutoSize
