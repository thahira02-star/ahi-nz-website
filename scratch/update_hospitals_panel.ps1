$files = @('index.html','planned-hvac-maintenance.html','preventative-maintenance.html','chiller-maintenance.html')
$checkSvg = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="9 12 11 14 15 10"></polyline></svg>'

$newInfoInner = @"
          <div class="industry-info-col">
            <span class="industry-card-eyebrow">Hospitals</span>
            <h3 class="industry-card-heading">Care cannot wait for a breakdown.</h3>
            <p class="industry-card-desc">Continuous cooling, air quality and redundancy checks keep clinical spaces stable around the clock.</p>
            <ul class="industry-points-list">
              <li class="industry-point-item">
                <span class="industry-check-icon" aria-hidden="true">
                  $checkSvg
                </span>
                <span>Continuous critical-zone thermal stability for surgical environments</span>
              </li>
              <li class="industry-point-item">
                <span class="industry-check-icon" aria-hidden="true">
                  $checkSvg
                </span>
                <span>Proactive chiller backup and redundancy system checks</span>
              </li>
              <li class="industry-point-item">
                <span class="industry-check-icon" aria-hidden="true">
                  $checkSvg
                </span>
                <span>Automated clinical compliance records for regulatory audits</span>
              </li>
            </ul>
            <a href="CTA_HREF" class="btn-industry-cta">
              <span>Request Service</span>
              <span class="btn-arrow" aria-hidden="true">&rarr;</span>
            </a>
          </div>
"@

foreach ($f in $files) {
  $c = [IO.File]::ReadAllText($f)
  $href = if ($f -eq 'index.html') { '#request-repair' } else { '#request-service' }
  $pat = '(?s)(<div id="panel-healthcare"[^>]*>.*?)(<div class="industry-info-col">.*?</div>)(\s*</div>)'
  if (-not [regex]::IsMatch($c, $pat)) { Write-Error "panel-healthcare not found in $f"; exit 1 }
  $repl = '$1' + ($newInfoInner.Replace('CTA_HREF', $href)) + '$3'
  $u = [regex]::new($pat).Replace($c, $repl, 1)
  [IO.File]::WriteAllText($f, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated Hospitals panel copy in $f"
}
