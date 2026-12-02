$p = 'index.html'
$c = [IO.File]::ReadAllText($p)

$hoverCss = @'
    .reasons-card:hover {
      background-color: #163865;
      border-color: #163865;
      box-shadow: 0 12px 28px rgba(22, 56, 101, 0.22);
      transform: translateY(-4px);
    }

    .reasons-card:hover .reasons-card-content {
      background-color: #163865;
    }

    .reasons-card:hover .reasons-card-heading {
      color: #FFFFFF;
    }

    .reasons-card:hover .reasons-card-caption {
      color: rgba(255, 255, 255, 0.88);
    }

    .reasons-card:hover .reasons-icon-box {
      background-color: rgba(255, 255, 255, 0.14);
      border: 1px solid rgba(255, 255, 255, 0.25);
      color: #FFFFFF;
    }

    .reasons-card:hover .reasons-icon-box svg {
      stroke: #FFFFFF;
    }

    .reasons-card:hover .reasons-placeholder-wrap {
      background-color: #22456E;
      background-image: radial-gradient(rgba(255, 255, 255, 0.22) 1px, transparent 1px);
      border-bottom-color: rgba(255, 255, 255, 0.28);
    }

    .reasons-card:hover .reasons-placeholder-kicker {
      color: #FFFFFF;
    }

    .reasons-card:hover .reasons-placeholder-title {
      color: rgba(255, 255, 255, 0.82);
    }
'@

if (-not $c.Contains('.reasons-card:hover .reasons-card-caption')) {
  $u = $c.Replace('.reasons-card-caption {', $hoverCss + "`r`n    .reasons-card-caption {")
} else {
  $u = $c
}

# Fix Card 2 & Card 3 placeholder kickers/titles & captions using instance Replace(..., 1)
$rxKicker = [regex]::new('<span class="reasons-placeholder-kicker">Trust Visual</span>')
$rxTitle  = [regex]::new('<p class="reasons-placeholder-title">Certified technician servicing commercial equipment</p>')
$rxCap    = [regex]::new('<p class="reasons-card-caption">Professional teams equipped for complex HVAC work, delivering minimal disruption, fast turnaround, and high-quality value for money\.</p>')

# Skip 1st occurrence (Trust) by matching from Flexibility onward
$flexIdx = $u.IndexOf('<!-- Pillar 2: Flexibility -->')
$optIdx  = $u.IndexOf('<!-- Pillar 3: Optimised Performance -->')
if ($flexIdx -lt 0 -or $optIdx -lt 0) { Write-Error "Card markers not found"; exit 1 }

$part1 = $u.Substring(0, $flexIdx)
$part2 = $u.Substring($flexIdx, $optIdx - $flexIdx)
$part3 = $u.Substring($optIdx)

$part2 = $rxKicker.Replace($part2, '<span class="reasons-placeholder-kicker">Flexibility Visual</span>', 1)
$part2 = $rxTitle.Replace($part2, '<p class="reasons-placeholder-title">Nationwide New Zealand HVAC service network</p>', 1)
$part2 = $rxCap.Replace($part2, '<p class="reasons-card-caption">Servicing all HVAC systems and manufacturers through a nationwide 24/7/365 network, tailored to any facility scale or job size.</p>', 1)

$part3 = $rxKicker.Replace($part3, '<span class="reasons-placeholder-kicker">Optimised Performance Visual</span>', 1)
$part3 = $rxTitle.Replace($part3, '<p class="reasons-placeholder-title">Engineer inspecting BMS diagnostic touchscreen</p>', 1)
$part3 = $rxCap.Replace($part3, '<p class="reasons-card-caption">Improves overall system efficiency with qualified engineers providing technical advice and proactive care to prevent future failures.</p>', 1)

$final = $part1 + $part2 + $part3
[IO.File]::WriteAllText($p, $final, [Text.UTF8Encoding]::new($false))
Write-Output "Updated reasons-card navy hover and distinct card content in $p"
