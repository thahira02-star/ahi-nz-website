$checkSvg = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="9 12 11 14 15 10"></polyline></svg>'

function Build-IndustrySection {
  param(
    [string]$SectionClass,
    [string]$TitleId,
    [string]$EyebrowClass,
    [string]$EyebrowText,
    [string]$TitleText,
    [string]$SubheadText,
    [string]$CtaHref,
    [string]$CtaLabel,
    [array]$Items
  )
  $tabs = ($Items | ForEach-Object -Begin { $idx = 0 } -Process {
    $activeCls = if ($idx -eq 0) { ' is-active' } else { '' }
    $selected = if ($idx -eq 0) { 'true' } else { 'false' }
    $idx++
    "          <button type=`"button`" class=`"industry-pill-tab$activeCls`" data-target=`"$($_.id)`" role=`"tab`" aria-selected=`"$selected`">$($_.tab)</button>"
  }) -join "`r`n"

  $panels = ($Items | ForEach-Object -Begin { $idx = 0 } -Process {
    $activeCls = if ($idx -eq 0) { ' is-active' } else { '' }
    $hiddenAttr = if ($idx -eq 0) { '' } else { ' hidden' }
    $idx++
    $pts = ($_.points | ForEach-Object {
      @"
              <li class="industry-point-item">
                <span class="industry-check-icon" aria-hidden="true">
                  $checkSvg
                </span>
                <span>$_</span>
              </li>
"@
    }) -join "`r`n"
    @"
        <div id="$($_.id)" class="industry-detail-card$activeCls" role="tabpanel"$hiddenAttr>
          <div class="industry-photo-col">
            <img src="$($_.img)" alt="$($_.alt)" class="industry-panel-img" loading="lazy">
          </div>
          <div class="industry-info-col">
            <span class="industry-card-eyebrow">$($_.eyebrow)</span>
            <h3 class="industry-card-heading">$($_.heading)</h3>
            <p class="industry-card-desc">$($_.desc)</p>
            <ul class="industry-points-list">
$pts
            </ul>
            <a href="$CtaHref" class="btn-industry-cta">
              <span>$CtaLabel</span>
              <span class="btn-arrow" aria-hidden="true">&rarr;</span>
            </a>
          </div>
        </div>
"@
  }) -join "`r`n"

  return @"
    <section class="$SectionClass" aria-labelledby="$TitleId">
      <div class="container">
        <div class="industry-focus-header">
          <span class="section-eyebrow $EyebrowClass">$EyebrowText</span>
          <h2 id="$TitleId" class="industry-focus-title">$TitleText</h2>
          <p class="industry-focus-subhead">$SubheadText</p>
        </div>

        <!-- Industry Filter Pill Tabs -->
        <div class="industry-tabs-nav" role="tablist" aria-label="Industries Supported">
$tabs
        </div>

$panels
      </div>
    </section>
"@
}

$imgHealthcare   = 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=1000&q=80'
$imgDataCentres  = 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=1000&q=80'
$imgManufacturing= 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1000&q=80'
$imgHospitality  = 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1000&q=80'
$imgCommercial   = 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1000&q=80'
$imgEducation    = 'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1000&q=80'
$imgRetail       = 'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1000&q=80'
$imgFood         = 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?auto=format&fit=crop&w=1000&q=80'
$imgPharma       = 'https://images.unsplash.com/photo-1582719471384-894fbb16e074?auto=format&fit=crop&w=1000&q=80'
$imgEnergy       = 'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&w=1000&q=80'

$configs = @{
  'index.html' = @{
    SectionClass = 'section-industries'
    TitleId      = 'industries-heading'
    EyebrowClass = 'industries-kicker'
    EyebrowText  = 'WHERE IT APPLIES'
    TitleText    = 'Industries We Support Across New Zealand'
    SubheadText  = 'Delivering emergency HVAC repair tailored to the operational demands, compliance criteria, and uptime requirements of essential commercial and industrial sectors.'
    CtaHref      = '#request-repair'
    CtaLabel     = 'Request Emergency Service'
    Items        = @(
      @{ id='panel-healthcare'; tab='Healthcare &amp; Hospitals'; img=$imgHealthcare; alt='Hospital and sterile surgical clinical healthcare facility'; eyebrow='HEALTHCARE &amp; HOSPITALS'; heading='Zero downtime for critical care.'; desc='Protecting critical patient care facilities, surgical suites, and clinical laboratories with rapid, compliant HVAC stabilization.'; points=@('Priority emergency response for surgical suites &amp; ICUs','24/7 stabilization of chillers, AHUs &amp; sterile filtration','Strict clinical compliance &amp; infection-control air handling') },
      @{ id='panel-datacentres'; tab='Data Centres'; img=$imgDataCentres; alt='High density data centre server room'; eyebrow='DATA CENTRES &amp; SERVER ROOMS'; heading='Protecting mission-critical uptime.'; desc='Preventing thermal throttling and hardware outages with rapid-response precision cooling and CRAC diagnostics.'; points=@('Immediate dispatch for CRAC, CRAH &amp; precision chiller faults','Hot-aisle containment thermal stabilization &amp; redundancy checks','Direct access to Carrier NZ critical cooling spare parts') },
      @{ id='panel-manufacturing'; tab='Manufacturing Facilities'; img=$imgManufacturing; alt='Industrial manufacturing plant and production line'; eyebrow='MANUFACTURING FACILITIES'; heading='Keeping production lines moving.'; desc='Minimizing costly plant downtime through fast mechanical, electrical, and process-cooling emergency repairs.'; points=@('Urgent process chiller &amp; industrial compressor fault recovery','Shift-aligned repairs to minimize production line interruptions','Heavy-duty plant diagnostics by master Carrier engineers') },
      @{ id='panel-hospitality'; tab='Hotels &amp; Hospitality'; img=$imgHospitality; alt='Luxury hospitality hotel lobby and suites'; eyebrow='HOTELS &amp; HOSPITALITY'; heading='Guest comfort without interruption.'; desc='Discreet, rapid-response climate restoration for hotels, resorts, commercial kitchens, and event venues.'; points=@('Quiet, low-impact emergency repairs across guest floors','Fast recovery for kitchen exhaust, VRF &amp; central hot-water plant','24/7 after-hours callout protecting guest satisfaction') },
      @{ id='panel-commercial'; tab='Commercial Buildings'; img=$imgCommercial; alt='Multi-storey commercial office tower'; eyebrow='COMMERCIAL BUILDINGS'; heading='Preserving tenant comfort and productivity.'; desc='Restoring corporate office air systems swiftly to preserve tenant comfort, productivity, and air quality.'; points=@('Rapid diagnostics for central chillers, VRF systems &amp; AHUs','Low-disruption emergency protocols keeping tenants working','Direct access to local Carrier New Zealand parts inventory') }
    )
  }
  'planned-hvac-maintenance.html' = @{
    SectionClass = 'section-industry-focus'
    TitleId      = 'industry-focus-title'
    EyebrowClass = 'industry-focus-kicker'
    EyebrowText  = 'WHERE THIS APPLIES'
    TitleText    = 'One approach, tuned to your building'
    SubheadText  = 'Every facility faces unique operational demands, compliance criteria, and occupancy schedules. We tailor planned HVAC maintenance to your building&rsquo;s specific architecture.'
    CtaHref      = '#request-service'
    CtaLabel     = 'Request Service'
    Items        = @(
      @{ id='panel-commercial'; tab='Commercial Buildings'; img=$imgCommercial; alt='Multi-storey commercial office building'; eyebrow='COMMERCIAL BUILDINGS'; heading='Reliable comfort across every floor.'; desc='Scheduled preventative servicing for chillers, AHUs, and VRF systems keeps tenant spaces comfortable and energy bills predictable.'; points=@('Planned seasonal tune-ups reducing peak-load energy waste','Low-disruption maintenance scheduled around office hours','Clear asset logs supporting NABERSNZ &amp; building compliance') },
      @{ id='panel-healthcare'; tab='Healthcare &amp; Hospitals'; img=$imgHealthcare; alt='Hospital and clinical healthcare facility'; eyebrow='HEALTHCARE &amp; HOSPITALS'; heading='Care cannot wait for a breakdown.'; desc='Structured start-up, filter checks, and redundancy testing keep clinical air quality and temperatures stable around the clock.'; points=@('Planned chiller &amp; AHU checks protecting surgical &amp; ward zones','Scheduled filter, coil, and pressure verification for compliance','Full Carrier service records ready for clinical audits') },
      @{ id='panel-hospitality'; tab='Hotels &amp; Hospitality'; img=$imgHospitality; alt='Luxury hotel and hospitality venue'; eyebrow='HOTELS &amp; HOSPITALITY'; heading='Comfort guests notice without disruption.'; desc='Proactive planned care across guest rooms, kitchens, and conference spaces prevents noisy faults and peak-season outages.'; points=@('Quiet off-peak servicing protecting guest experience','Kitchen ventilation, chiller &amp; domestic hot-water readiness','Pre-summer &amp; pre-winter tuning for high occupancy') },
      @{ id='panel-education'; tab='Education &amp; Universities'; img=$imgEducation; alt='University campus and education buildings'; eyebrow='EDUCATION &amp; UNIVERSITIES'; heading='Healthy air for focused learning.'; desc='Term-break maintenance schedules keep lecture halls, labs, and campus buildings efficient, quiet, and compliant year-round.'; points=@('Holiday-window servicing with zero classroom disruption','CO2, fresh-air &amp; classroom thermal comfort calibration','Multi-building campus asset tracking under one agreement') },
      @{ id='panel-retail'; tab='Retail &amp; Shopping Centres'; img=$imgRetail; alt='Commercial shopping centre and retail stores'; eyebrow='RETAIL &amp; SHOPPING CENTRES'; heading='Comfort that keeps people shopping.'; desc='Planned maintenance balances temperatures across anchor stores, food courts, and concourses even during peak weekend footfall.'; points=@('Dynamic load tuning for high-footfall retail environments','Centralized rooftop &amp; chiller plant reliability checks','Fewer emergency callouts during peak trading periods') }
    )
  }
  'preventative-maintenance.html' = @{
    SectionClass = 'section-industry-focus'
    TitleId      = 'industry-focus-title'
    EyebrowClass = 'industry-focus-kicker'
    EyebrowText  = 'WHERE THIS APPLIES'
    TitleText    = 'One approach, tuned to your building'
    SubheadText  = 'Every facility faces unique operational demands, compliance criteria, and occupancy schedules. We tailor preventative maintenance agreements to your building&rsquo;s specific HVAC architecture.'
    CtaHref      = '#request-service'
    CtaLabel     = 'Request Service'
    Items        = @(
      @{ id='panel-manufacturing'; tab='Manufacturing Facilities'; img=$imgManufacturing; alt='Industrial manufacturing plant and production line'; eyebrow='MANUFACTURING FACILITIES'; heading='Production stays on schedule.'; desc='Preventative inspections and seasonal calibration protect process cooling, plant equipment, and continuous shift output.'; points=@('Scheduled wear-part checks preventing unscheduled line stops','Process chiller &amp; compressor efficiency verification','Shift-friendly service windows with genuine Carrier parts') },
      @{ id='panel-healthcare'; tab='Healthcare &amp; Hospitals'; img=$imgHealthcare; alt='Hospital and clinical healthcare facility'; eyebrow='HEALTHCARE &amp; HOSPITALS'; heading='Care cannot wait for a breakdown.'; desc='Routine preventative checks, air quality verification, and redundancy testing keep clinical environments stable 24/7.'; points=@('Critical-zone thermal &amp; pressure stability checks','Proactive chiller backup &amp; sterile filtration maintenance','Automated service documentation for clinical audits') },
      @{ id='panel-food'; tab='Food Processing Facilities'; img=$imgFood; alt='Food processing and cold-chain facility'; eyebrow='FOOD PROCESSING FACILITIES'; heading='Unbroken cold-chain compliance.'; desc='Preventative refrigeration and HVAC servicing safeguards strict temperature bands, hygiene standards, and product shelf life.'; points=@('Strict temperature-band verification across processing lines','Condenser, evaporator &amp; refrigerant leak prevention checks','MPI &amp; food-safety audit-ready maintenance logs') },
      @{ id='panel-pharma'; tab='Pharmaceutical Facilities'; img=$imgPharma; alt='Pharmaceutical cleanroom and laboratory facility'; eyebrow='PHARMACEUTICAL FACILITIES'; heading='Precision control for regulated spaces.'; desc='Disciplined preventative maintenance preserves cleanroom differential pressures, humidity tolerances, and GMP compliance.'; points=@('Tight humidity, temperature &amp; HEPA filtration verification','Scheduled calibration supporting GMP &amp; ISO validation','Zero-surprise parts replacement before drift occurs') },
      @{ id='panel-datacentres'; tab='Data Centres'; img=$imgDataCentres; alt='High density data centre server room'; eyebrow='DATA CENTRES'; heading='Precision cooling for always-on operations.'; desc='Planned preventative checks protect servers, UPS rooms, and chillers long before thermal drift becomes downtime.'; points=@('Proactive CRAC, CRAH &amp; chilled-water loop inspections','Redundancy failover &amp; airflow balance verification','Long-term cooling capacity &amp; lifecycle planning') }
    )
  }
  'predictive-maintenance.html' = @{
    SectionClass = 'section-industry-focus'
    TitleId      = 'industry-focus-title'
    EyebrowClass = 'industry-focus-kicker'
    EyebrowText  = 'WHERE THIS APPLIES'
    TitleText    = 'One approach, tuned to your building'
    SubheadText  = 'Every facility faces unique operational demands, compliance criteria, and occupancy schedules. We tailor continuous condition monitoring to your building&rsquo;s specific HVAC architecture.'
    CtaHref      = '#request-repair'
    CtaLabel     = 'Request Service'
    Items        = @(
      @{ id='panel-manufacturing'; tab='Manufacturing Facilities'; img=$imgManufacturing; alt='Industrial manufacturing plant and production line'; eyebrow='MANUFACTURING FACILITIES'; heading='Production stays on schedule.'; desc='Early vibration, oil, and thermal alerts catch bearing wear and process-cooling drift before assembly lines ever stop.'; points=@('Continuous vibration &amp; compressor health analytics','Shift-based load telemetry optimizing daily runtime','Planned interventions replacing costly emergency downtime') },
      @{ id='panel-datacentres'; tab='Data Centres'; img=$imgDataCentres; alt='High density data centre server room'; eyebrow='DATA CENTRES'; heading='Precision cooling for always-on operations.'; desc='Real-time telemetry protects servers, UPS rooms, and chillers weeks before thermal anomalies become outages.'; points=@('Real-time airflow &amp; delta-T diagnostics preventing hot-spots','Continuous health tracking for chillers, pumps &amp; CRACs','Predictive capacity forecasting for server expansion') },
      @{ id='panel-pharma'; tab='Pharmaceutical Facilities'; img=$imgPharma; alt='Pharmaceutical cleanroom and laboratory facility'; eyebrow='PHARMACEUTICAL FACILITIES'; heading='Continuous compliance for cleanrooms.'; desc='Automated sensor analytics detect humidity, pressure, and AHU drift early to protect sensitive batches and GMP compliance.'; points=@('Early drift detection on cleanroom humidity &amp; pressure','Continuous monitoring of critical glycol &amp; chiller loops','Digital trend logs supporting regulatory QA audits') },
      @{ id='panel-food'; tab='Food Processing Facilities'; img=$imgFood; alt='Food processing and cold-chain facility'; eyebrow='FOOD PROCESSING FACILITIES'; heading='Protecting cold-chain reliability.'; desc='Predictive fault detection flags compressor strain and refrigerant loss early, safeguarding perishable stock and production.'; points=@('24/7 superheat, discharge temp &amp; refrigerant trend alerts','Early warning before cold-store temperature excursions','Energy-waste reduction across high-load refrigeration') },
      @{ id='panel-energy'; tab='Energy &amp; Utilities'; img=$imgEnergy; alt='Energy and utility infrastructure plant'; eyebrow='ENERGY &amp; UTILITIES'; heading='Resilient cooling for critical infrastructure.'; desc='Condition-based monitoring keeps control rooms, substations, and central plant running reliably under peak demand.'; points=@('Remote telemetry across distributed utility &amp; plant sites','Early electrical &amp; VSD anomaly alerts before trip','Data-driven maintenance scheduling for high-availability assets') }
    )
  }
  'chiller-maintenance.html' = @{
    SectionClass = 'section-industries'
    TitleId      = 'industries-heading'
    EyebrowClass = 'industries-kicker'
    EyebrowText  = 'WHERE IT APPLIES'
    TitleText    = 'Industries We Support Across New Zealand'
    SubheadText  = 'Delivering Carrier-certified chiller maintenance tailored to the thermal loads, compliance criteria, and uptime requirements of essential commercial and industrial sectors.'
    CtaHref      = '#request-service'
    CtaLabel     = 'Request Service'
    Items        = @(
      @{ id='panel-healthcare'; tab='Healthcare &amp; Hospitals'; img=$imgHealthcare; alt='Hospital and sterile surgical clinical healthcare facility'; eyebrow='HEALTHCARE &amp; HOSPITALS'; heading='Zero downtime for critical care.'; desc='Protecting hospital surgical suites, MRI cooling, and clinical wards with reliable, Carrier-certified central chiller care.'; points=@('Scheduled water-cooled &amp; air-cooled chiller inspections','Tube brushing, oil analysis &amp; approach-temp verification','24/7 standby support protecting critical hospital cooling') },
      @{ id='panel-datacentres'; tab='Data Centres'; img=$imgDataCentres; alt='High density data centre server room'; eyebrow='DATA CENTRES'; heading='Protecting mission-critical uptime.'; desc='Maintaining high-efficiency central chilled-water plant to keep server halls cool under continuous 24/7 thermal loads.'; points=@('Centrifugal, screw &amp; free-cooling chiller optimization','VFD, condenser &amp; chilled-water pump performance tuning','Zero-disruption maintenance preserving N+1 redundancy') },
      @{ id='panel-manufacturing'; tab='Manufacturing Facilities'; img=$imgManufacturing; alt='Industrial manufacturing plant and production line'; eyebrow='MANUFACTURING FACILITIES'; heading='Keeping production lines moving.'; desc='Reliable process chiller maintenance prevents overheating, protects tooling, and reduces peak industrial power consumption.'; points=@('Process chiller compressor &amp; heat-exchanger servicing','Refrigerant charge, leak &amp; glycol concentration checks','Planned outage servicing aligned to plant shutdowns') },
      @{ id='panel-commercial'; tab='Commercial Buildings'; img=$imgCommercial; alt='Multi-storey commercial office tower'; eyebrow='COMMERCIAL BUILDINGS'; heading='Preserving tenant comfort and efficiency.'; desc='Clean, calibrated commercial chillers deliver consistent comfort across multi-storey offices while lowering energy bills.'; points=@('Seasonal chiller start-up, shutdown &amp; load optimization','Reduced kW/ton energy use across central HVAC plant','Direct access to genuine Carrier New Zealand parts') },
      @{ id='panel-hospitality'; tab='Hotels &amp; Hospitality'; img=$imgHospitality; alt='Luxury hospitality hotel lobby and suites'; eyebrow='HOTELS &amp; HOSPITALITY'; heading='Silent reliability for guest comfort.'; desc='Proactive chiller care ensures quiet operation and uninterrupted cooling across guest rooms, lobbies, and event venues.'; points=@('Quiet vibration &amp; acoustic checks on central chiller plant','Pre-summer capacity tuning for peak tourist seasons','24/7 emergency backup protecting guest satisfaction') }
    )
  }
}

foreach ($file in $configs.Keys) {
  $cfg = $configs[$file]
  $newSection = Build-IndustrySection @cfg
  $c = [IO.File]::ReadAllText($file)
  $pat = '(?s)<section class="(?:section-industries|section-industry-focus)" aria-labelledby="(?:industries-heading|industry-focus-title)">.*?</section>'
  if (-not [regex]::IsMatch($c, $pat)) {
    Write-Error "Industry section not found in $file"
    exit 1
  }
  $u = [regex]::Replace($c, $pat, $newSection, 1)
  [IO.File]::WriteAllText($file, $u, [Text.UTF8Encoding]::new($false))
  Write-Output "Updated $file"
}
