foreach ($f in Get-Item *.html) {
  $c = [IO.File]::ReadAllText($f.FullName)
  $u = $c
  $u = [regex]::Replace($u, '(--ahi-text-heading:\s*)#0F172A\b', '${1}#0D0D0D', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  $u = [regex]::Replace($u, '(?i)(\.(?:form-step-title|case-card-story-heading|care-replica-card-title|section-title-h2|what-is-heading|reasons-trust-title|importance-title|partnership-title|why-maintain-title|offering-title|planned-benefits-title|importance-showcase-title|how-it-works-title|industry-focus-title|form-panel-title|form-left-title|planned-handover-title|planned-industries-title|add-benefits-title|process-title|pdm-savings-title|pdm-process-heading|case-study-headline|care-replica-heading|pillar-sec-title|options-sec-title|industry-card-heading|reasons-card-heading|emergency-card-title|service-card-title|hiw-step-title|planned-benefit-heading|add-benefit-title|pdm-savings-label)\s*\{[^}]*?)#0F172A\b', '${1}#0D0D0D')
  if ($u -ne $c) {
    [IO.File]::WriteAllText($f.FullName, $u, [Text.UTF8Encoding]::new($false))
    Write-Output ('Updated ' + $f.Name)
  }
}
