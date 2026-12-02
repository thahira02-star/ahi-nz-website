$p = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($p)

$cssPat = '(?s)\.planned-checklist-group\s*\{.*?\}\s*\.planned-check-card\s*\{.*?\}\s*\.planned-check-icon\s*\{.*?\}\s*\.planned-check-icon svg\s*\{.*?\}\s*\.planned-check-text\s*\{.*?\}'
$cssRepl = @'
.planned-checklist-group {
      display: flex;
      flex-direction: column;
      gap: 0;
      margin-bottom: 26px;
      width: 100%;
      border-top: 1px solid #E2E8F0;
    }

    .planned-check-card {
      background: #FFFFFF;
      border: none;
      border-bottom: 1px solid #E2E8F0;
      border-radius: 0;
      padding: 13px 12px;
      min-height: auto;
      box-sizing: border-box;
      display: flex;
      align-items: center;
      gap: 20px;
      width: 100%;
      position: relative;
      cursor: default;
      transition: background-color 0.22s ease, padding-left 0.22s ease, border-color 0.22s ease;
    }

    .planned-check-card::before {
      content: '';
      position: absolute;
      left: 0;
      top: 0;
      bottom: 0;
      width: 3px;
      background-color: #163865;
      transform: scaleY(0);
      transform-origin: center;
      transition: transform 0.22s ease;
    }

    .planned-check-card:hover {
      background-color: #F5F7FA;
      padding-left: 18px;
    }

    .planned-check-card:hover::before {
      transform: scaleY(1);
    }

    .planned-check-icon {
      width: auto;
      height: auto;
      min-width: 24px;
      background: transparent;
      border-radius: 0;
      display: flex;
      align-items: center;
      justify-content: flex-start;
      font-family: 'Montserrat', sans-serif;
      font-size: 12px;
      font-weight: 700;
      letter-spacing: 0.04em;
      color: #163865;
      flex-shrink: 0;
      transition: color 0.22s ease, transform 0.22s ease;
    }

    .planned-check-card:hover .planned-check-icon {
      color: #163865;
      transform: translateX(2px);
    }

    .planned-check-text {
      font-family: 'Montserrat', sans-serif;
      font-size: 14px;
      font-weight: 500;
      color: #393A3B;
      line-height: 1.45;
      transition: color 0.22s ease, transform 0.22s ease;
    }

    .planned-check-card:hover .planned-check-text {
      color: #0D0D0D;
      transform: translateX(4px);
    }
'@

$htmlPat = '(?s)<div class="planned-checklist-group">.*?</div>\s*<!-- Single Primary CTA Button -->'
$htmlRepl = @'
<div class="planned-checklist-group">
              <!-- Item 1 -->
              <div class="planned-check-card">
                <div class="planned-check-icon" aria-hidden="true">01</div>
                <span class="planned-check-text">Start-up of new equipment after installation</span>
              </div>

              <!-- Item 2 -->
              <div class="planned-check-card">
                <div class="planned-check-icon" aria-hidden="true">02</div>
                <span class="planned-check-text">Re-commissioning after seasonal shutdown</span>
              </div>

              <!-- Item 3 -->
              <div class="planned-check-card">
                <div class="planned-check-icon" aria-hidden="true">03</div>
                <span class="planned-check-text">Factory engineer support &amp; Pre-start-up checklist</span>
              </div>

              <!-- Item 4 -->
              <div class="planned-check-card">
                <div class="planned-check-icon" aria-hidden="true">04</div>
                <span class="planned-check-text">Owner training and familiarisation</span>
              </div>

              <!-- Item 5 -->
              <div class="planned-check-card">
                <div class="planned-check-icon" aria-hidden="true">05</div>
                <span class="planned-check-text">Operations and maintenance manuals handed over</span>
              </div>
            </div>

            <!-- Single Primary CTA Button -->
'@

if (-not [regex]::IsMatch($c, $cssPat)) { Write-Error "CSS pattern not found"; exit 1 }
if (-not [regex]::IsMatch($c, $htmlPat)) { Write-Error "HTML pattern not found"; exit 1 }

$u = [regex]::Replace($c, $cssPat, $cssRepl, 1)
$u = [regex]::Replace($u, $htmlPat, $htmlRepl, 1)
[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated planned-checklist-group in $p"
