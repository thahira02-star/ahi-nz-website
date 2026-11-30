$files = Get-Item *.html,scratch\apply_responsive.ps1
$pat = '#[0-9a-fA-F]{3,6}\b'
$files | ForEach-Object {
  Select-String -Path $_.FullName -Pattern $pat -AllMatches | ForEach-Object {
    foreach ($m in $_.Matches) {
      $m.Value.ToUpper()
    }
  }
} | Group-Object | Sort-Object Count -Descending | Select-Object -First 40 Count,Name | Format-Table -AutoSize
