$p = 'index.html'
$c = [IO.File]::ReadAllText($p)

$cssPat = '(?s)\.reasons-checklist\s*\{.*?\}\s*\.reasons-check-item\s*\{.*?\}\s*\.reasons-check-bullet\s*\{.*?\}\s*\.reasons-check-bullet svg\s*\{.*?\}'
$cssRepl = @'
.reasons-card-caption {
      font-family: 'Montserrat', sans-serif;
      font-size: 14px;
      line-height: 1.6;
      color: #475569;
      font-weight: 400;
      margin: 0;
    }
'@

$captions = @(
  'Professional teams equipped for complex HVAC work, delivering minimal disruption, fast turnaround, and high-quality value for money.',
  'Servicing all HVAC systems and manufacturers through a nationwide 24/7/365 network, tailored to any facility scale or job size.',
  'Improves overall system efficiency with qualified engineers providing technical advice and proactive care to prevent future failures.'
)

if (-not [regex]::IsMatch($c, $cssPat)) { Write-Error "CSS pattern not found"; exit 1 }
$u = [regex]::Replace($c, $cssPat, $cssRepl, 1)

$ulPat = '(?s)<ul class="reasons-checklist">.*?</ul>'
$matches = [regex]::Matches($u, $ulPat)
if ($matches.Count -ne 3) { Write-Error "Expected 3 reasons-checklist blocks, found $($matches.Count)"; exit 1 }

for ($i = 0; $i -lt 3; $i++) {
  $u = [regex]::Replace($u, $ulPat, "<p class=`"reasons-card-caption`">$($captions[$i])</p>", 1)
}

[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated 3 reasons cards to 2.5-line captions in $p"
