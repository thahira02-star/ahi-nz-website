$p = 'index.html'
$c = [IO.File]::ReadAllText($p)

$gridPat = '(?s)\.what-is-grid\s*\{[^}]*\}\s*\.what-is-photo-wrapper\s*\{[^}]*\}'
$gridRepl = @'
.what-is-grid {
      display: grid;
      grid-template-columns: 520px 1fr;
      gap: 44px;
      align-items: center;
    }

    .what-is-photo-wrapper {
      width: 100%;
      max-width: 520px;
      border-radius: 5px;
      overflow: hidden;
      box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.08), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
      border: 1px solid var(--ahi-border-light);
    }
'@

$cardPat = '(?s)\.what-is-list-item\s*\{.*?\}\s*\.what-is-list-item:hover\s*\{.*?\}\s*\.what-is-card-top\s*\{.*?\}\s*\.what-is-card-num\s*\{.*?\}\s*\.check-circle-blue\s*\{.*?\}\s*\.check-circle-blue svg\s*\{.*?\}'
$cardRepl = @'
.what-is-list-item {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 12px;
      padding: 18px 20px;
      background-color: #FFFFFF;
      border: 1px solid #E2E8F0;
      border-radius: 8px;
      box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
      transition: background-color 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease, transform 0.25s ease;
    }

    .what-is-list-item:hover {
      background-color: #FFFFFF;
      border-color: #163865;
      box-shadow: 0 12px 28px rgba(22, 56, 101, 0.12);
      transform: translateY(-4px);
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
      transition: color 0.25s ease;
    }

    .what-is-list-item:hover .what-is-card-num {
      color: #163865;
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
      transition: background-color 0.25s ease, color 0.25s ease, transform 0.25s ease;
    }

    .what-is-list-item:hover .check-circle-blue {
      background-color: #163865;
      color: #FFFFFF;
      transform: scale(1.06);
    }

    .check-circle-blue svg {
      width: 17px;
      height: 17px;
      color: #163865;
      transition: color 0.25s ease;
    }

    .what-is-list-item:hover .check-circle-blue svg {
      color: #FFFFFF;
    }
'@

if (-not [regex]::IsMatch($c, $gridPat)) { Write-Error "Grid pattern not found"; exit 1 }
if (-not [regex]::IsMatch($c, $cardPat)) { Write-Error "Card pattern not found"; exit 1 }

$u = [regex]::Replace($c, $gridPat, $gridRepl, 1)
$u = [regex]::Replace($u, $cardPat, $cardRepl, 1)
[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated what-is-grid and white-fill hover cards in $p"
