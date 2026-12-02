$p = 'index.html'
$c = [IO.File]::ReadAllText($p)

$cssPat = '(?s)\.what-is-list\s*\{.*?\}\s*\.what-is-list-item\s*\{.*?\}\s*\.check-circle-blue\s*\{.*?\}\s*\.check-circle-blue svg\s*\{.*?\}\s*\.what-is-list-text\s*\{.*?\}'
$cssRepl = @'
.what-is-list {
      list-style: none;
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 14px;
      margin-bottom: 26px;
    }

    .what-is-list-item {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 12px;
      padding: 16px 18px;
      background-color: #F5F7FA;
      border: 1px solid #E2E8F0;
      border-left: 3px solid #163865;
      border-radius: 8px;
      transition: background-color 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease, transform 0.2s ease;
    }

    .what-is-list-item:hover {
      background-color: #FFFFFF;
      border-color: #CBD5E1;
      border-left-color: #163865;
      box-shadow: 0 8px 20px rgba(22, 56, 101, 0.08);
      transform: translateY(-2px);
    }

    .what-is-card-top {
      width: 100%;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .what-is-card-num {
      font-family: 'Montserrat', sans-serif;
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 0.08em;
      color: #64748B;
    }

    .check-circle-blue {
      width: 34px;
      height: 34px;
      border-radius: 8px;
      background-color: #EFF6FF;
      color: #163865;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      margin-top: 0;
    }

    .check-circle-blue svg {
      width: 17px;
      height: 17px;
      color: #163865;
    }

    .what-is-list-text {
      font-size: 13.5px;
      line-height: 1.5;
      color: var(--ahi-text-secondary);
      font-weight: 500;
      white-space: normal;
    }
'@

$htmlPat = '(?s)<ul class="what-is-list">.*?</ul>'
$htmlRepl = @'
<ul class="what-is-list">
            <li class="what-is-list-item">
              <div class="what-is-card-top">
                <span class="check-circle-blue" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                </span>
                <span class="what-is-card-num">01</span>
              </div>
              <span class="what-is-list-text">AHI Carrier Service offers nationwide commercial HVAC system repairs.</span>
            </li>
            <li class="what-is-list-item">
              <div class="what-is-card-top">
                <span class="check-circle-blue" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"></polygon></svg>
                </span>
                <span class="what-is-card-num">02</span>
              </div>
              <span class="what-is-list-text">Nationwide engineers providing rapid emergency and planned repair work.</span>
            </li>
            <li class="what-is-list-item">
              <div class="what-is-card-top">
                <span class="check-circle-blue" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"></path></svg>
                </span>
                <span class="what-is-card-num">03</span>
              </div>
              <span class="what-is-list-text">Extensive technical expertise minimizing commercial plant downtime.</span>
            </li>
            <li class="what-is-list-item">
              <div class="what-is-card-top">
                <span class="check-circle-blue" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path><path d="m9 12 2 2 4-4"></path></svg>
                </span>
                <span class="what-is-card-num">04</span>
              </div>
              <span class="what-is-list-text">Fast, efficient repair response providing complete peace of mind.</span>
            </li>
          </ul>
'@

if (-not [regex]::IsMatch($c, $cssPat)) { Write-Error "CSS pattern not found"; exit 1 }
if (-not [regex]::IsMatch($c, $htmlPat)) { Write-Error "HTML pattern not found"; exit 1 }

$u = [regex]::Replace($c, $cssPat, $cssRepl, 1)
$u = [regex]::Replace($u, $htmlPat, $htmlRepl, 1)
[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated CSS + HTML for what-is-list in $p"
