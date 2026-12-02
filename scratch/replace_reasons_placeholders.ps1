$p = 'index.html'
$c = [IO.File]::ReadAllText($p)

$cssMarker = '.reasons-card-photo {'
$placeholderCss = @'
    .reasons-placeholder-wrap {
      background-color: #F5F7FA;
      background-image: radial-gradient(#CBD5E1 1px, transparent 1px);
      background-size: 18px 18px;
      border-bottom: 1.5px dashed #94A3B8;
      height: 220px;
      padding: 20px 18px;
      box-sizing: border-box;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      text-align: center;
      gap: 6px;
    }

    .reasons-placeholder-icon {
      width: 48px;
      height: 48px;
      border-radius: 12px;
      background: #FFFFFF;
      border: 1px solid #E2E8F0;
      color: #163865;
      display: flex;
      align-items: center;
      justify-content: center;
      box-shadow: 0 6px 16px rgba(15, 23, 42, 0.07);
      margin-bottom: 4px;
      flex-shrink: 0;
    }

    .reasons-placeholder-kicker {
      font-family: 'Montserrat', sans-serif;
      font-size: 15px;
      font-weight: 700;
      color: #163865;
      letter-spacing: -0.01em;
      margin: 0;
    }

    .reasons-placeholder-title {
      font-family: 'Montserrat', sans-serif;
      font-size: 12px;
      font-weight: 400;
      color: #64748B;
      line-height: 1.4;
      max-width: 280px;
      margin: 0;
    }

    .reasons-placeholder-pill {
      display: inline-block;
      margin-top: 4px;
      padding: 4px 12px;
      background: #FFFFFF;
      border: 1px solid #E2E8F0;
      border-radius: 9999px;
      font-family: 'Montserrat', sans-serif;
      font-size: 11px;
      font-weight: 600;
      color: #334155;
      box-shadow: 0 2px 6px rgba(15, 23, 42, 0.05);
    }

    .reasons-card-photo {
'@

if (-not $c.Contains($cssMarker)) { Write-Error "CSS marker not found"; exit 1 }
$u = $c.Replace($cssMarker, $placeholderCss)

$svg = '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><circle cx="8.5" cy="8.5" r="1.5"></circle><polyline points="21 15 16 10 5 21"></polyline></svg>'

$items = @(
  @{ kicker = 'Trust Visual'; title = 'Certified technician servicing commercial equipment' },
  @{ kicker = 'Flexibility Visual'; title = 'Nationwide New Zealand HVAC service network' },
  @{ kicker = 'Optimised Performance Visual'; title = 'Engineer inspecting BMS diagnostic touchscreen' }
)

$photoPat = '(?s)<div class="reasons-photo-wrap">\s*<img[^>]+>\s*</div>'
$matches = [regex]::Matches($u, $photoPat)
if ($matches.Count -ne 3) { Write-Error "Expected 3 reasons-photo-wrap blocks, found $($matches.Count)"; exit 1 }

for ($i = 0; $i -lt 3; $i++) {
  $ph = @"
<div class="reasons-photo-wrap reasons-placeholder-wrap">
            <div class="reasons-placeholder-icon" aria-hidden="true">
              $svg
            </div>
            <span class="reasons-placeholder-kicker">$($items[$i].kicker)</span>
            <p class="reasons-placeholder-title">$($items[$i].title)</p>
            <span class="reasons-placeholder-pill">Image Placeholder &bull; 800 &times; 580px</span>
          </div>
"@
  $u = [regex]::Replace($u, $photoPat, $ph, 1)
}

[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Replaced 3 reasons images with placeholders in $p"
