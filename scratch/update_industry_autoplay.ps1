$files = @('index.html','chiller-maintenance.html','planned-hvac-maintenance.html','predictive-maintenance.html','preventative-maintenance.html')

$oldJsPat = '(?s)var industryIdx = 0;.*?startIndustryLoop\(\);'
$newJs = @'
var industryIdx = 0;
      var industryTimer = null;
      var industryDelayTimer = null;
      var industrySection = document.querySelector('.section-industries, .section-industry-focus');
      var industryVisible = false;

      function stopIndustryLoop() {
        if (industryDelayTimer) { clearTimeout(industryDelayTimer); industryDelayTimer = null; }
        if (industryTimer) { clearInterval(industryTimer); industryTimer = null; }
      }

      function startIndustryLoop() {
        if (industryTabs.length <= 1) return;
        stopIndustryLoop();
        industryDelayTimer = setTimeout(function () {
          industryTimer = setInterval(function () {
            industryIdx = (industryIdx + 1) % industryTabs.length;
            switchIndustryTab(industryTabs[industryIdx]);
          }, 1000);
        }, 1000);
      }

      industryTabs.forEach(function (tab, idx) {
        if (tab.classList.contains('is-active')) industryIdx = idx;
        tab.addEventListener('click', function () {
          industryIdx = idx;
          switchIndustryTab(this);
          if (industryVisible) startIndustryLoop();
        });
        tab.addEventListener('focus', function () {
          industryIdx = idx;
          switchIndustryTab(this);
          if (industryVisible) startIndustryLoop();
        });
      });

      if (industrySection && 'IntersectionObserver' in window) {
        var obs = new IntersectionObserver(function (entries) {
          entries.forEach(function (entry) {
            if (entry.isIntersecting) {
              industryVisible = true;
              startIndustryLoop();
            } else {
              industryVisible = false;
              stopIndustryLoop();
            }
          });
        }, { threshold: 0.25 });
        obs.observe(industrySection);
      } else {
        industryVisible = true;
        startIndustryLoop();
      }
'@

foreach ($f in $files) {
  $c = [IO.File]::ReadAllText($f)
  if (-not [regex]::IsMatch($c, $oldJsPat)) {
    Write-Error "Industry loop pattern not found in $f"
    exit 1
  }
  $u = [regex]::new($oldJsPat).Replace($c, $newJs, 1)
  [IO.File]::WriteAllText($f, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated scroll-triggered 1s industry loop in $f"
}
