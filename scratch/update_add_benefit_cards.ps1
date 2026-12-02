$p = 'planned-hvac-maintenance.html'
$c = [IO.File]::ReadAllText($p)

$cssTarget = '    /* Icon Badges */'
$headerCss = @'
    /* Header Row: Icon left + Heading right + Divider below */
    .add-benefit-header-row {
      display: flex;
      align-items: center;
      gap: 16px;
      padding-bottom: 20px;
      margin-bottom: 22px;
      border-bottom: 1px solid #E2E8F0;
    }

    .add-benefit-card-navy .add-benefit-header-row {
      border-bottom-color: rgba(255, 255, 255, 0.16);
    }

    /* Icon Badges */
'@

if (-not $c.Contains($cssTarget)) { Write-Error "CSS target not found"; exit 1 }
$u = $c.Replace($cssTarget, $headerCss)

# Remove margin-bottom: 24px from icon boxes and headings, add flex-shrink: 0 on icon boxes
$u = [regex]::Replace($u, '(?s)(\.add-benefit-icon-box-light\s*\{[^}]*?)margin-bottom:\s*24px;', '${1}margin-bottom: 0; flex-shrink: 0;')
$u = [regex]::Replace($u, '(?s)(\.add-benefit-icon-box-navy\s*\{[^}]*?)margin-bottom:\s*24px;', '${1}margin-bottom: 0; flex-shrink: 0;')
$u = [regex]::Replace($u, '(?s)(\.add-benefit-heading-light\s*\{[^}]*?)margin:\s*0 0 24px 0;', '${1}margin: 0;')
$u = [regex]::Replace($u, '(?s)(\.add-benefit-heading-navy\s*\{[^}]*?)margin:\s*0 0 24px 0;', '${1}margin: 0;')

# Wrap Card 1 icon + heading in .add-benefit-header-row
$card1Pat = '(?s)(<div class="add-benefit-card-light">\s*)(<div class="add-benefit-icon-box-light".*?</div>\s*<h3 class="add-benefit-heading-light">.*?</h3>)'
$card1Repl = '$1<div class="add-benefit-header-row">' + "`r`n              " + '$2' + "`r`n            </div>"
if (-not [regex]::IsMatch($u, $card1Pat)) { Write-Error "Card 1 pattern not found"; exit 1 }
$u = [regex]::new($card1Pat).Replace($u, $card1Repl, 1)

# Wrap Card 2 icon + heading in .add-benefit-header-row
$card2Pat = '(?s)(<div class="add-benefit-card-navy">\s*)(<div class="add-benefit-icon-box-navy".*?</div>\s*<h3 class="add-benefit-heading-navy">.*?</h3>)'
$card2Repl = '$1<div class="add-benefit-header-row">' + "`r`n              " + '$2' + "`r`n            </div>"
if (-not [regex]::IsMatch($u, $card2Pat)) { Write-Error "Card 2 pattern not found"; exit 1 }
$u = [regex]::new($card2Pat).Replace($u, $card2Repl, 1)

[IO.File]::WriteAllText($p, $u, [Text.UTF8Encoding]::new($false))
Write-Output "Updated add-benefit cards header row and divider in $p"
