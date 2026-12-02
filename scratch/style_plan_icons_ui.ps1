$p = 'chiller-maintenance.html'
$c = [IO.File]::ReadAllText($p)

$pat = '(?s)\.plan-checklist\s*\{.*?\.plan-card-dark \.plan-check-icon\s*\{.*?\}'
$repl = @'
.plan-checklist {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 8px;
      margin-bottom: 32px;
    }

    .plan-check-item {
      display: flex;
      align-items: center;
      gap: 14px;
      font-size: 14px;
      line-height: 1.45;
      padding: 7px 10px;
      border-radius: 8px;
      transition: background-color 0.2s ease, transform 0.2s ease;
    }

    .plan-card-light .plan-check-item:hover {
      background-color: #F5F7FA;
      transform: translateX(4px);
    }

    .plan-card-dark .plan-check-item:hover {
      background-color: rgba(255, 255, 255, 0.08);
      transform: translateX(4px);
    }

    .plan-check-icon {
      width: 30px;
      height: 30px;
      border-radius: 50%;
      flex-shrink: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-top: 0;
      transition: background-color 0.2s ease, color 0.2s ease, transform 0.2s ease;
    }

    .plan-check-icon svg {
      width: 15px;
      height: 15px;
    }

    .plan-card-light .plan-check-icon {
      background: #EFF6FF;
      color: #163865;
    }

    .plan-card-light .plan-check-item:hover .plan-check-icon {
      background: #163865;
      color: #FFFFFF;
    }

    .plan-card-dark .plan-check-icon {
      background: rgba(255, 255, 255, 0.14);
      color: #FFFFFF;
    }

    .plan-card-dark .plan-check-item:hover .plan-check-icon {
      background: #FFFFFF;
      color: #163865;
    }
'@

if (-not [regex]::IsMatch($c, $pat)) { Write-Error "Pattern not found"; exit 1 }
$u = [regex]::new($pat).Replace($c, $repl, 1)
[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated plan-checklist UI in $p"
