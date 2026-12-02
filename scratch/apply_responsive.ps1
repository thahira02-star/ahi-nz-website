$responsiveCss = @'
    /* ==========================================================================
       AHI RESPONSIVE OVERRIDES (ISOLATED <= 1180PX — 1536PX DESKTOP UNCHANGED)
       ========================================================================== */
    .btn-hero-primary {
      background-color: #163865 !important;
      color: #FFFFFF !important;
      border: 1px solid rgba(255, 255, 255, 0.55) !important;
      border-radius: 4px !important;
      padding: 0 22px !important;
      height: 44px !important;
      font-size: 14px !important;
      font-weight: 500 !important;
      gap: 10px !important;
      transition: background-color 0.2s ease, border-color 0.2s ease, transform 0.15s ease, box-shadow 0.2s ease;
    }
    .btn-hero-primary::after {
      content: '';
      width: 15px;
      height: 15px;
      flex-shrink: 0;
      display: inline-block;
      background-repeat: no-repeat;
      background-position: center;
      background-size: contain;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23FFFFFF' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cline x1='5' y1='12' x2='19' y2='12'/%3E%3Cpolyline points='12 5 19 12 12 19'/%3E%3C/svg%3E");
      transition: transform 0.2s ease;
    }
    .btn-hero-primary:hover {
      background-color: #163865 !important;
      color: #FFFFFF !important;
      border-color: rgba(255, 255, 255, 0.85) !important;
    }
    .btn-hero-primary:hover::after {
      transform: translateX(3px);
    }
    .btn-hero-secondary {
      background: rgba(255, 255, 255, 0.14) !important;
      backdrop-filter: blur(10px) !important;
      -webkit-backdrop-filter: blur(10px) !important;
      border: 1px solid rgba(255, 255, 255, 0.45) !important;
      color: #FFFFFF !important;
      border-radius: 4px !important;
      padding: 0 22px !important;
      height: 44px !important;
      font-size: 14px !important;
      font-weight: 500 !important;
      gap: 10px !important;
      transition: background-color 0.2s ease, border-color 0.2s ease, transform 0.15s ease;
    }
    .btn-hero-secondary::after {
      content: '';
      width: 15px;
      height: 15px;
      flex-shrink: 0;
      display: inline-block;
      background-repeat: no-repeat;
      background-position: center;
      background-size: contain;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23FFFFFF' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M3 18v-6a9 9 0 0 1 18 0v6'/%3E%3Cpath d='M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z'/%3E%3C/svg%3E");
    }
    .btn-hero-secondary:hover {
      background: rgba(255, 255, 255, 0.24) !important;
      border-color: rgba(255, 255, 255, 0.75) !important;
      color: #FFFFFF !important;
    }
    .btn-arched-explore {
      background-color: rgba(255, 255, 255, 0.09) !important;
      color: #FFFFFF !important;
      border: 1px solid rgba(255, 255, 255, 0.48) !important;
      border-radius: 5px !important;
      padding: 12px 24px !important;
      font-size: 13.5px !important;
      font-weight: 500 !important;
      gap: 10px !important;
    }
    .btn-arched-explore:hover {
      background-color: rgba(255, 255, 255, 0.18) !important;
      border-color: #FFFFFF !important;
      color: #FFFFFF !important;
    }
    .btn-arched-consult {
      background-color: transparent !important;
      color: #FFFFFF !important;
      border: 1px solid rgba(255, 255, 255, 0.78) !important;
      border-radius: 5px !important;
      padding: 12px 24px !important;
      font-size: 13.5px !important;
      font-weight: 500 !important;
      gap: 10px !important;
    }
    .btn-arched-consult:hover {
      background-color: rgba(255, 255, 255, 0.12) !important;
      border-color: #FFFFFF !important;
      color: #FFFFFF !important;
    }
    .service-card-link:hover {
      color: #163865 !important;
    }
    @keyframes industryCardFade {
      from { opacity: 0.65; transform: translateY(4px); }
      to   { opacity: 1; transform: translateY(0); }
    }
    .industry-detail-card.is-active {
      animation: industryCardFade 0.35s ease;
    }
    @media (min-width: 1181px) {
      h2 {
        font-size: 34px !important;
      }
    }
    @media (min-width: 961px) {
      .industry-detail-card {
        height: 300px !important;
        min-height: 300px !important;
        max-height: 300px !important;
        align-items: stretch !important;
      }
      .industry-photo-col {
        height: 300px !important;
        min-height: 300px !important;
        max-height: 300px !important;
      }
      .industry-panel-img {
        height: 300px !important;
        min-height: 300px !important;
        max-height: 300px !important;
        object-fit: cover !important;
      }
      .industry-info-col {
        padding: 0 40px !important;
        height: 300px !important;
        min-height: 300px !important;
        max-height: 300px !important;
      }
      .industry-card-eyebrow {
        font-size: 13px !important;
        font-weight: 500 !important;
        color: #64748B !important;
        text-transform: none !important;
        letter-spacing: 0 !important;
        margin-bottom: 6px !important;
      }
      .industry-card-heading {
        font-size: 24px !important;
        font-weight: 600 !important;
        color: #0D0D0D !important;
        margin-bottom: 10px !important;
      }
      .industry-card-desc {
        font-size: 13.5px !important;
        line-height: 1.55 !important;
        color: #64748B !important;
        margin-bottom: 18px !important;
      }
      .industry-points-list {
        gap: 10px !important;
        margin-bottom: 22px !important;
      }
      .industry-point-item {
        font-size: 13.5px !important;
        color: #393A3B !important;
        gap: 10px !important;
      }
      .btn-industry-cta {
        height: 42px !important;
        padding: 0 22px !important;
        background-color: #163865 !important;
        color: #FFFFFF !important;
        border-radius: 6px !important;
        font-size: 13.5px !important;
        font-weight: 600 !important;
        width: auto !important;
      }
    }
    @media (max-width: 1180px) {
      .container {
        padding-left: 32px;
        padding-right: 32px;
      }
      .utility-left-cluster,
      .utility-right-cluster {
        gap: 12px;
      }
      .utility-search-container {
        width: clamp(150px, 19vw, 230px);
        margin-left: 2px;
      }
      .nav-links-menu {
        gap: 22px;
      }
      .commercial-mega-menu {
        left: 24px;
        right: 24px;
        width: auto;
      }
      .what-is-grid {
        grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
        gap: 32px;
      }
      .what-is-list-text {
        white-space: normal;
      }
      .planned-carousel-viewport,
      .carousel-viewport,
      .equip-maintained-sec {
        overflow: hidden;
      }
      .arched-cta-inner {
        padding: 0 32px !important;
      }
      .why-left-visual-card {
        width: 100% !important;
        max-width: 100% !important;
        min-height: 280px !important;
        height: 280px !important;
        margin: 0 !important;
      }
      .why-right-stack {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 18px !important;
      }
      .why-feature-row-card.why-bento-wide {
        grid-column: span 2 !important;
        flex-direction: row !important;
        align-items: center !important;
        gap: 20px !important;
      }
      .why-bento-wide .why-row-desc {
        padding-left: 20px !important;
        border-left: 1px solid #E2E8F0 !important;
      }
      .process-stepper-track {
        display: block !important;
      }
      .process-stepper-grid {
        grid-template-columns: repeat(5, minmax(0, 1fr)) !important;
        gap: 10px !important;
      }
      .case-study-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 22px !important;
        align-items: stretch !important;
      }
      .case-study-card {
        height: 100%;
      }
      .case-card-top {
        height: 185px !important;
        padding: 18px 20px !important;
      }
      .case-card-body {
        padding: 18px 20px !important;
      }
    }

    @media (min-width: 541px) and (max-width: 1180px) {
      .case-study-carousel-wrapper {
        position: relative;
      }
      .case-study-grid {
        display: flex !important;
        flex-wrap: nowrap !important;
        overflow-x: auto !important;
        scroll-snap-type: x mandatory;
        scrollbar-width: none;
        gap: 20px !important;
        align-items: stretch !important;
      }
      .case-study-grid::-webkit-scrollbar {
        display: none;
      }
      .case-study-card {
        flex: 0 0 calc((100% - 20px) / 2) !important;
        min-width: 0;
        scroll-snap-align: start;
        height: auto !important;
      }
      .case-carousel-arrow {
        display: flex !important;
      }
      .case-carousel-arrow.prev {
        left: -16px !important;
      }
      .case-carousel-arrow.next {
        right: -16px !important;
      }
    }

    @media (max-width: 960px) {
      html, body {
        overflow-x: clip;
      }
      .top-utility-bar {
        display: none !important;
      }
      .main-navigation-bar {
        height: 76px;
      }
      .brand-logo-img {
        width: 62px !important;
        height: 62px !important;
        max-height: 62px !important;
      }
      .nav-links-menu,
      .nav-menu-list,
      .nav-cta-btn,
      .nav-actions-cluster,
      .nav-whatsapp-btn,
      .hero-eyebrow-nav,
      .commercial-mega-menu {
        display: none !important;
      }
      .nav-actions-cluster {
        gap: 12px;
      }
      .mobile-menu-trigger {
        display: inline-flex !important;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        border-radius: 6px;
        border: 1px solid #E2E8F0;
        background: #FFFFFF;
        color: #163865;
        cursor: pointer;
      }
      .hero-section {
        height: auto;
        min-height: 440px;
        padding: 48px 0;
        background-position: 62% top !important;
      }
      .hero-grid-2col {
        grid-template-columns: 1fr;
        gap: 28px;
      }
      .hero-heading {
        font-size: 36px !important;
        line-height: 1.18;
      }
      .hero-subtitle {
        font-size: 16.5px !important;
        line-height: 1.55;
      }
      .section-title-h2,
      .what-is-heading,
      .reasons-trust-title,
      .how-it-works-title,
      .industry-focus-title,
      .form-panel-title,
      .arched-cta-title,
      .form-left-title,
      .planned-handover-title,
      .planned-benefits-title,
      .planned-industries-title,
      .add-benefits-title,
      .process-title,
      .partnership-title,
      .pdm-savings-title,
      .pdm-process-heading,
      .calm-ops-title,
      .case-study-headline,
      .confidence-title,
      .care-replica-heading,
      .pillar-sec-title,
      .options-sec-title {
        font-size: 30px !important;
        line-height: 1.24;
      }
      .section-lead-text,
      .reasons-trust-subtitle,
      .how-it-works-desc,
      .industry-focus-subhead,
      .form-panel-desc,
      .arched-cta-desc,
      .form-left-desc,
      .planned-benefits-lead,
      .planned-industries-subhead {
        font-size: 15.5px !important;
        line-height: 1.55;
      }
      .industry-card-heading {
        font-size: 21px !important;
      }
      .services-header-row {
        gap: 24px;
      }
      .services-view-all {
        white-space: nowrap;
        flex-shrink: 0;
      }
      .form-left-panel,
      .form-right-panel {
        padding: 36px 32px !important;
      }
      .form-contact-cluster {
        display: grid !important;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 16px;
        margin-top: 20px;
        margin-bottom: 24px;
        align-items: stretch;
      }
      .form-contact-row {
        align-items: flex-start !important;
        gap: 14px;
        padding: 14px 16px;
        background: rgba(255, 255, 255, 0.06);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 10px;
        box-sizing: border-box;
      }
      .form-icon-circle {
        flex-shrink: 0;
        margin-top: 2px;
      }
      .form-indicators-strip {
        display: grid !important;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 12px 16px !important;
        padding-top: 18px;
        margin-top: 4px;
        width: 100%;
        box-sizing: border-box;
      }
      .indicator-item {
        justify-content: flex-start;
        white-space: nowrap;
        font-size: 13px;
      }
      .what-is-grid,
      .partnership-grid-2col,
      .why-maintain-grid-2col,
      .case-study-main-grid,
      .form-master-card,
      .importance-banner,
      .industry-detail-card,
      .dashboard-split-layout {
        grid-template-columns: 1fr !important;
        height: auto !important;
        min-height: auto !important;
        max-height: none !important;
      }
      .what-is-photo-wrapper {
        max-width: 100%;
      }
      .what-is-photo-wrapper img,
      .partnership-photo {
        height: auto;
        max-height: 320px;
        aspect-ratio: 16 / 10;
        object-position: center top !important;
      }
      .planned-handover-media {
        max-width: 640px;
        width: 100%;
        margin: 0 auto;
        min-height: auto !important;
        height: 320px !important;
        overflow: hidden;
      }
      .planned-handover-img {
        position: relative !important;
        width: 100% !important;
        height: 100% !important;
        object-fit: cover !important;
        object-position: center 15% !important;
      }
      .care-replica-container {
        grid-template-columns: 1fr !important;
        gap: 28px !important;
      }
      .care-replica-img-wrap {
        max-width: 640px;
        width: 100%;
        margin: 0 auto;
        min-height: auto !important;
        height: 320px !important;
      }
      .care-replica-img {
        position: relative !important;
        width: 100% !important;
        height: 100% !important;
        object-fit: cover !important;
        object-position: center 20% !important;
      }
      .care-replica-cards-container {
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        gap: 14px !important;
      }
      .options-grid {
        grid-template-columns: 1fr !important;
        gap: 24px !important;
      }
      .options-preview-card {
        order: -1;
      }
      .options-preview-img-wrap {
        min-height: 240px !important;
        padding: 28px 24px !important;
      }
      .options-sec-lead {
        font-size: 15px !important;
        line-height: 1.55;
      }
      .split-banner-wrap {
        width: 100%;
        left: auto;
        right: auto;
        margin-left: 0;
        margin-right: 0;
        background-image: url('Reference files/equipments-banner-bg-tablet.jpg') !important;
        background-size: cover !important;
        background-position: left center !important;
      }
      .split-banner-card {
        grid-template-columns: 1.15fr 1fr !important;
        height: auto !important;
        min-height: 370px !important;
      }
      .split-banner-media {
        min-height: 370px;
        height: auto;
      }
      .split-banner-content {
        padding: 40px 28px 40px 8px !important;
        min-height: 370px;
        height: auto;
        background: transparent !important;
      }
      .split-banner-eyebrow {
        font-size: 10.5px;
        margin-bottom: 10px;
      }
      .split-banner-title {
        white-space: normal;
        font-size: 21px;
        line-height: 1.24;
        margin-bottom: 10px;
      }
      .split-banner-desc {
        font-size: 12.5px;
        line-height: 1.5;
        margin-bottom: 16px;
        max-width: 100%;
      }
      .split-banner-chips-cluster {
        gap: 6px;
        margin-bottom: 18px;
      }
      .split-chip {
        padding: 6px 11px;
        font-size: 11.5px;
      }
      .split-banner-enquire-btn {
        height: 40px;
        padding: 0 22px;
        font-size: 13px;
      }
      .services-grid-4col,
      .confidence-grid-8col,
      .pdm-savings-grid,
      .metrics-grid-4col,
      .pdm-process-grid,
      .calm-ops-grid,
      .emergencies-grid-6col,
      .industries-grid-6col {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 20px;
        align-items: stretch !important;
      }
      .calm-hero-card,
      .calm-card {
        height: 100%;
        box-sizing: border-box;
      }
      .calm-hero-card {
        grid-column: span 1 !important;
        flex-direction: column;
        align-items: flex-start;
        justify-content: center;
        padding: 28px 24px;
      }
      .calm-ops-grid > .calm-card:nth-child(2) {
        grid-column: span 1 !important;
      }
      .how-it-works-process {
        grid-template-columns: 1fr;
        gap: 28px;
      }
      .how-it-works-process::before,
      .pdm-process-connector-line {
        display: none;
      }
      .process-stepper-wrap {
        padding-top: 0 !important;
      }
      .process-stepper-track {
        display: block !important;
        position: absolute !important;
        left: 23px !important;
        right: auto !important;
        top: 38px !important;
        bottom: 38px !important;
        width: 2px !important;
        height: auto !important;
        background-color: #CBD5E1 !important;
      }
      .process-stepper-grid {
        display: flex !important;
        flex-direction: column !important;
        gap: 12px !important;
      }
      .process-step-item {
        display: grid !important;
        grid-template-columns: 48px minmax(0, 1fr) !important;
        column-gap: 20px !important;
        row-gap: 4px !important;
        align-items: center !important;
        text-align: left !important;
        padding: 14px 16px 14px 0 !important;
        border-bottom: 1px solid #F1F5F9;
      }
      .process-step-item:last-child {
        border-bottom: none;
      }
      .step-circle-badge {
        grid-column: 1;
        grid-row: 1 / span 2;
        margin-bottom: 0 !important;
        align-self: center;
      }
      .step-name {
        grid-column: 2;
        grid-row: 1;
        margin: 0 !important;
      }
      .step-summary {
        grid-column: 2;
        grid-row: 2;
        max-width: 100% !important;
      }
      .reasons-grid-3col {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 24px;
      }
      .offering-plans-grid,
      .process-stages-grid,
      .partnership-cards-3row {
        grid-template-columns: 1fr !important;
        gap: 24px;
      }
      .planned-industries-header {
        flex-wrap: wrap;
        gap: 16px;
      }
      .footer-tier-1 {
        display: grid !important;
        grid-template-columns: 1fr !important;
        gap: 32px !important;
        padding-bottom: 36px !important;
      }
      .footer-links-grid-left {
        display: grid !important;
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        gap: 24px 16px !important;
      }
      .footer-parts-card {
        min-height: auto !important;
        padding: 28px 24px !important;
      }
      .equipment-directory-matrix {
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        gap: 16px !important;
      }
      .equipment-dir-item {
        min-height: 260px !important;
        height: 260px !important;
      }
      .equipment-photo-frame {
        height: 100% !important;
        width: 100% !important;
        inset: 0 !important;
      }
      .equipment-item-body {
        padding: 16px 14px !important;
      }
      .equipment-item-title {
        white-space: normal !important;
      }
    }

    @media (max-width: 768px) {
      .container {
        padding-left: 20px;
        padding-right: 20px;
      }
      .hero-heading {
        font-size: 31px !important;
        line-height: 1.2;
      }
      .hero-subtitle {
        font-size: 15.5px !important;
        line-height: 1.55;
      }
      .section-title-h2,
      .what-is-heading,
      .reasons-trust-title,
      .importance-title,
      .partnership-title,
      .why-maintain-title,
      .offering-title,
      .planned-benefits-title,
      .importance-showcase-title,
      .how-it-works-title,
      .industry-focus-title,
      .form-panel-title,
      .arched-cta-title,
      .form-left-title,
      .planned-handover-title,
      .planned-industries-title,
      .add-benefits-title,
      .process-title,
      .pdm-savings-title,
      .pdm-process-heading,
      .calm-ops-title,
      .case-study-headline,
      .confidence-title,
      .care-replica-heading,
      .pillar-sec-title,
      .options-sec-title {
        font-size: 26px !important;
        line-height: 1.25;
      }
      .section-lead-text,
      .reasons-trust-subtitle,
      .how-it-works-desc,
      .industry-focus-subhead,
      .form-panel-desc,
      .arched-cta-desc,
      .form-left-desc,
      .planned-benefits-lead,
      .planned-industries-subhead {
        font-size: 14.5px !important;
        line-height: 1.55;
      }
      .industry-card-heading {
        font-size: 20px !important;
      }
      .planned-benefits-grid,
      .pillar-grid {
        grid-template-columns: 1fr !important;
      }
      .pillar-title br {
        display: none;
      }
      .pillar-desc {
        max-width: 540px !important;
      }
      .dashboard-category-tabs,
      .facility-grid-3x2 {
        grid-template-columns: repeat(2, minmax(0, 1fr));
      }
      .industry-tabs-row {
        flex-wrap: wrap;
        gap: 8px;
      }
      .footer-contact-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        gap: 20px !important;
      }
      .footer-links-grid-left {
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        gap: 28px 20px !important;
      }
      .footer-tier-2,
      .dealer-row,
      .legal-row {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
      }
      .form-grid-2col {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 16px;
      }
      .form-left-panel,
      .form-right-panel {
        padding: 32px 26px !important;
      }
      .ahi-chatbot-root {
        right: 16px;
        bottom: 16px;
      }
      .ahi-chatbot-bubble {
        max-width: 240px;
        font-size: 13px;
      }
      .equipment-directory-matrix {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
        gap: 14px !important;
      }
      .equipment-dir-item {
        min-height: 250px !important;
        height: 250px !important;
      }
      .arched-cta-wrap {
        border-radius: 36px 36px 0 0 !important;
        padding: 48px 0 44px !important;
      }
      .arched-cta-inner {
        padding: 0 20px !important;
      }
    }

    @media (max-width: 540px) {
      .container {
        padding-left: 16px;
        padding-right: 16px;
      }
      .main-navigation-bar {
        height: 68px;
      }
      .brand-logo-img {
        width: 54px !important;
        height: 54px !important;
        max-height: 54px !important;
      }
      .services-grid-4col,
      .confidence-grid-8col,
      .pdm-savings-grid,
      .metrics-grid-4col,
      .pdm-process-grid,
      .calm-ops-grid,
      .emergencies-grid-6col,
      .industries-grid-6col,
      .equipment-directory-matrix,
      .dashboard-category-tabs,
      .facility-grid-3x2,
      .form-grid-2col,
      .reasons-grid-3col {
        grid-template-columns: 1fr !important;
        gap: 16px;
      }
      .what-is-list {
        grid-template-columns: 1fr !important;
        gap: 12px !important;
      }
      .calm-ops-grid {
        gap: 12px !important;
      }
      .calm-hero-card {
        padding: 20px 18px !important;
        gap: 14px !important;
        height: auto !important;
        min-height: 0 !important;
      }
      .calm-hero-top-row {
        margin-bottom: 10px !important;
        gap: 10px !important;
      }
      .calm-hero-icon {
        width: 34px !important;
        height: 34px !important;
      }
      .calm-hero-title {
        font-size: 20px !important;
        line-height: 1.25 !important;
        margin-bottom: 6px !important;
      }
      .calm-hero-desc {
        font-size: 13px !important;
        line-height: 1.45 !important;
      }
      .calm-card {
        padding: 18px 18px !important;
        height: auto !important;
        min-height: 0 !important;
      }
      .calm-card-icon {
        width: 36px !important;
        height: 36px !important;
        margin-bottom: 10px !important;
      }
      .calm-card-title {
        font-size: 16px !important;
        margin-bottom: 5px !important;
      }
      .calm-card-desc {
        font-size: 13px !important;
        line-height: 1.45 !important;
      }
      .footer-links-grid-left {
        grid-template-columns: 1fr !important;
        gap: 20px !important;
      }
      .footer-contact-grid {
        grid-template-columns: 1fr !important;
        gap: 16px !important;
      }
      .footer-tier-1 > * {
        min-width: 0;
      }
      .footer-parts-card {
        width: 100% !important;
        max-width: 100% !important;
        min-width: 0 !important;
        box-sizing: border-box !important;
        padding: 22px 18px !important;
        overflow: hidden;
      }
      .parts-card-header-row {
        align-items: flex-start;
        gap: 12px;
      }
      .parts-card-title {
        font-size: 15px;
        line-height: 1.35;
      }
      .parts-logos-row {
        flex-wrap: wrap;
        justify-content: center;
        gap: 14px 18px;
        margin-bottom: 20px;
      }
      .carrier-logo-img {
        height: 32px;
        max-width: 100px;
      }
      .toshiba-logo-img {
        height: 22px;
        max-width: 96px;
      }
      .parts-totaline-logo-wrap {
        height: 28px;
        padding: 0 10px;
      }
      .parts-totaline-logo-text {
        font-size: 13px;
      }
      .split-banner-wrap {
        background-image: url('Reference files/equipments-banner-bg-mobile.jpg') !important;
        background-size: cover !important;
        background-position: left center !important;
        background-repeat: no-repeat !important;
        background-color: #163865 !important;
      }
      .split-banner-card {
        grid-template-columns: 1fr !important;
        height: auto !important;
        min-height: 0 !important;
      }
      .split-banner-media {
        display: none !important;
      }
      .split-banner-content {
        padding: 28px 20px 32px !important;
        min-height: auto !important;
        height: auto !important;
        margin-top: 0 !important;
        position: relative;
        z-index: 2;
        align-items: flex-start !important;
        text-align: left !important;
        background: rgba(16, 47, 88, 0.56) !important;
      }
      .split-banner-eyebrow {
        font-size: 10.5px;
        margin-bottom: 8px;
      }
      .split-banner-title {
        font-size: 21px !important;
        line-height: 1.25;
        margin-bottom: 10px;
      }
      .split-banner-desc {
        font-size: 13px;
        line-height: 1.5;
        max-width: 100%;
        margin-left: 0;
        margin-right: 0;
        margin-bottom: 16px;
      }
      .split-banner-chips-cluster {
        justify-content: flex-start !important;
        align-self: flex-start !important;
        gap: 8px;
        margin-bottom: 18px;
      }
      .split-chip {
        padding: 6px 12px;
        font-size: 12px;
      }
      .split-banner-enquire-btn {
        height: 42px;
        padding: 0 24px;
        font-size: 13.5px;
      }
      .hero-section {
        padding: 36px 0;
        min-height: 440px;
        background-position: 56% top !important;
      }
      .hero-heading {
        font-size: 26px !important;
        line-height: 1.22;
      }
      .hero-subtitle {
        font-size: 14.5px !important;
        line-height: 1.55;
      }
      .section-eyebrow {
        font-size: 11px !important;
        letter-spacing: 0.1em;
      }
      .section-title-h2,
      .what-is-heading,
      .reasons-trust-title,
      .importance-title,
      .partnership-title,
      .why-maintain-title,
      .offering-title,
      .planned-benefits-title,
      .importance-showcase-title,
      .how-it-works-title,
      .industry-focus-title,
      .form-panel-title,
      .arched-cta-title,
      .form-left-title,
      .planned-handover-title,
      .planned-industries-title,
      .add-benefits-title,
      .process-title,
      .pdm-savings-title,
      .pdm-process-heading,
      .calm-ops-title,
      .case-study-headline,
      .confidence-title,
      .care-replica-heading,
      .pillar-sec-title,
      .options-sec-title {
        font-size: 23px !important;
        line-height: 1.26;
      }
      .planned-handover-title br,
      .partnership-title br {
        display: none;
      }
      .partnership-title {
        font-size: 22px !important;
      }
      .section-lead-text,
      .reasons-trust-subtitle,
      .how-it-works-desc,
      .industry-focus-subhead,
      .form-panel-desc,
      .arched-cta-desc,
      .form-left-desc,
      .planned-benefits-lead,
      .planned-industries-subhead {
        font-size: 14px !important;
        line-height: 1.55;
      }
      .industry-card-heading {
        font-size: 18px !important;
        line-height: 1.3;
      }
      .reasons-card-heading,
      .emergency-card-title,
      .service-card-title,
      .hiw-step-title {
        font-size: 16px !important;
        line-height: 1.3;
      }
      .hero-cta-group,
      .hero-actions {
        flex-direction: column;
        align-items: stretch;
        gap: 12px;
      }
      .hero-cta-group a,
      .hero-actions a,
      .btn-primary-hero,
      .btn-secondary-hero {
        width: 100%;
        justify-content: center;
        text-align: center;
      }
      .what-is-photo-wrapper img,
      .partnership-photo {
        height: auto !important;
        max-height: 240px;
        aspect-ratio: 16 / 10;
        object-position: center top !important;
      }
      .planned-handover-media {
        max-width: 100%;
        height: 220px !important;
      }
      .care-replica-img-wrap {
        max-width: 100%;
        height: 220px !important;
      }
      .care-replica-cards-container {
        grid-template-columns: 1fr !important;
        gap: 10px !important;
        margin-bottom: 18px !important;
      }
      .care-replica-cards-container::before {
        display: none !important;
      }
      .care-replica-card {
        flex-direction: row !important;
        align-items: center !important;
        gap: 14px !important;
        padding: 14px 16px !important;
      }
      .care-replica-icon-box {
        width: 40px !important;
        height: 40px !important;
        margin-bottom: 0 !important;
      }
      .care-replica-card-title {
        font-size: 14.5px !important;
      }
      .care-replica-card-text {
        font-size: 12.5px !important;
        line-height: 1.4 !important;
      }
      .care-replica-heading br,
      .care-replica-desc br {
        display: none;
      }
      .btn-care-brochure {
        width: 100%;
        justify-content: center;
      }
      .options-grid {
        grid-template-columns: 1fr !important;
        gap: 20px !important;
      }
      .options-preview-img-wrap {
        min-height: 200px !important;
        padding: 24px 18px !important;
      }
      .options-sec-lead {
        font-size: 14px !important;
        line-height: 1.55;
      }
      .opt-header {
        padding: 14px 16px !important;
        gap: 12px !important;
      }
      .opt-item.is-active .opt-body {
        padding: 0 16px 16px 16px !important;
      }
      .industry-card-heading,
      .industry-point-item,
      .case-pillar-label {
        white-space: normal;
      }
      .equipment-dir-item {
        min-height: 220px !important;
        height: 220px !important;
      }
      .equipment-item-body {
        padding: 18px 16px !important;
      }
      .equipment-item-title {
        font-size: 15.5px !important;
      }
      .hiw-timeline-track {
        padding-left: 28px !important;
      }
      .hiw-card-wrapper::before {
        left: -16px !important;
      }
      .hiw-step-card {
        padding: 16px !important;
        gap: 10px !important;
      }
      .hiw-step-left {
        align-items: flex-start !important;
        gap: 12px !important;
        width: 100%;
      }
      .hiw-step-num {
        font-size: 16px !important;
        min-width: 22px !important;
        line-height: 36px;
      }
      .hiw-step-icon-badge {
        width: 36px !important;
        height: 36px !important;
      }
      .hiw-step-badge {
        margin-left: 82px !important;
        font-size: 12.5px !important;
        color: #163865 !important;
        background: #EFF6FF !important;
        padding: 4px 10px !important;
        border-radius: 999px !important;
      }
      .arched-cta-wrap {
        border-radius: 28px 28px 0 0 !important;
        padding: 40px 0 36px !important;
      }
      .arched-cta-inner {
        padding: 0 20px !important;
      }
      .arched-cta-btns {
        flex-direction: column;
        align-items: stretch;
        gap: 12px;
      }
      .btn-arched-explore,
      .btn-arched-consult {
        width: 100%;
        justify-content: center;
        box-sizing: border-box;
      }
      .services-header-row {
        flex-direction: column;
        align-items: flex-start !important;
        gap: 12px;
        margin-bottom: 24px;
      }
      .services-view-all {
        white-space: nowrap;
      }
      .form-left-panel,
      .form-right-panel {
        padding: 26px 20px !important;
      }
      .form-contact-cluster {
        grid-template-columns: 1fr !important;
        gap: 16px;
        margin-bottom: 20px;
      }
      .form-indicators-strip {
        display: grid !important;
        grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
        align-items: center !important;
        gap: 8px !important;
        padding-top: 14px !important;
      }
      .indicator-item {
        display: inline-flex !important;
        flex-direction: row !important;
        align-items: center !important;
        justify-content: flex-start !important;
        gap: 5px !important;
        font-size: 10px !important;
        line-height: 1.25 !important;
        white-space: normal !important;
      }
      .indicator-item svg {
        width: 11px !important;
        height: 11px !important;
        flex-shrink: 0;
      }
      .form-submit-btn,
      .btn-submit-form {
        width: 100%;
        justify-content: center;
      }
      .why-left-visual-card {
        min-height: 260px !important;
        height: auto !important;
        padding-top: 90px;
      }
      .why-right-stack {
        grid-template-columns: 1fr !important;
      }
      .why-feature-row-card.why-bento-wide {
        grid-column: span 1 !important;
        flex-direction: column !important;
        align-items: flex-start !important;
      }
      .why-bento-wide .why-row-desc {
        padding-left: 0 !important;
        border-left: none !important;
      }
      .case-study-grid {
        grid-template-columns: 1fr !important;
        gap: 20px !important;
      }
      .case-card-top {
        height: 170px !important;
        padding: 16px !important;
      }
      .case-card-body {
        padding: 16px !important;
      }
    }

    /* Mobile Navigation Drawer */
    .ahi-mobile-backdrop {
      display: none;
      position: fixed;
      inset: 0;
      background: rgba(15, 23, 42, 0.5);
      z-index: 9998;
    }
    .ahi-mobile-backdrop.is-open {
      display: block;
    }
    .ahi-mobile-drawer {
      display: none;
      position: fixed;
      top: 0;
      right: 0;
      width: min(340px, 88vw);
      height: 100vh;
      background: #FFFFFF;
      z-index: 9999;
      box-shadow: -8px 0 30px rgba(15, 23, 42, 0.18);
      flex-direction: column;
      overflow-y: auto;
      font-family: 'Montserrat', sans-serif;
    }
    .ahi-mobile-drawer.is-open {
      display: flex;
    }
    .ahi-mobile-drawer-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 16px 20px;
      background: #163865;
      color: #FFFFFF;
    }
    .ahi-mobile-drawer-title {
      font-size: 15px;
      font-weight: 600;
    }
    .ahi-mobile-close {
      background: transparent;
      border: none;
      color: #FFFFFF;
      font-size: 24px;
      line-height: 1;
      cursor: pointer;
      padding: 4px 8px;
    }
    .ahi-mobile-nav-list {
      list-style: none;
      padding: 12px 16px;
      margin: 0;
      display: flex;
      flex-direction: column;
      gap: 4px;
    }
    .ahi-mobile-nav-link {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 12px 10px;
      color: #1E293B;
      font-size: 14.5px;
      font-weight: 500;
      text-decoration: none;
      border-radius: 6px;
    }
    .ahi-mobile-nav-link:hover {
      background: #F1F5F9;
      color: #163865;
    }
    .ahi-mobile-sublist {
      list-style: none;
      padding: 2px 0 8px 16px;
      margin: 0;
      display: flex;
      flex-direction: column;
      gap: 2px;
      border-left: 2px solid #E2E8F0;
      margin-left: 10px;
    }
    .ahi-mobile-sublist a {
      display: block;
      padding: 8px 10px;
      font-size: 13.5px;
      color: #475569;
      text-decoration: none;
      border-radius: 6px;
    }
    .ahi-mobile-sublist a:hover {
      background: #F1F5F9;
      color: #163865;
    }
    .ahi-mobile-drawer-foot {
      margin-top: auto;
      padding: 16px 20px 24px;
      border-top: 1px solid #E2E8F0;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }
    .ahi-mobile-cta {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      height: 44px;
      background: #163865;
      color: #FFFFFF;
      font-size: 14px;
      font-weight: 600;
      border-radius: 6px;
      text-decoration: none;
    }
    .ahi-mobile-contact {
      font-size: 13px;
      color: #475569;
      display: flex;
      flex-direction: column;
      gap: 6px;
    }
    .ahi-mobile-contact a {
      color: #163865;
      text-decoration: none;
      font-weight: 500;
    }
'@

$drawerHtmlTemplate = @'
  <!-- AHI MOBILE NAVIGATION DRAWER -->
  <div id="ahi-mobile-backdrop" class="ahi-mobile-backdrop" onclick="closeAhiMobileMenu()"></div>
  <aside id="ahi-mobile-drawer" class="ahi-mobile-drawer" aria-label="Mobile Navigation">
    <div class="ahi-mobile-drawer-head">
      <span class="ahi-mobile-drawer-title">AHI Carrier NZ</span>
      <button type="button" class="ahi-mobile-close" aria-label="Close navigation menu" onclick="closeAhiMobileMenu()">&times;</button>
    </div>
    <ul class="ahi-mobile-nav-list">
      <li><a href="index.html" class="ahi-mobile-nav-link" onclick="closeAhiMobileMenu()">Home</a></li>
      <li><a href="index.html#about" class="ahi-mobile-nav-link" onclick="closeAhiMobileMenu()">About us</a></li>
      <li><a href="index.html#products" class="ahi-mobile-nav-link" onclick="closeAhiMobileMenu()">Products</a></li>
      <li><a href="index.html#spare-parts" class="ahi-mobile-nav-link" onclick="closeAhiMobileMenu()">Spare Parts</a></li>
      <li>
        <span class="ahi-mobile-nav-link" style="font-weight:600;color:#163865;">Commercial Services</span>
        <ul class="ahi-mobile-sublist">
          <li><a href="index.html" onclick="closeAhiMobileMenu()">Emergency HVAC Repair</a></li>
          <li><a href="chiller-maintenance.html" onclick="closeAhiMobileMenu()">Chiller Maintenance</a></li>
          <li><a href="planned-hvac-maintenance.html" onclick="closeAhiMobileMenu()">Planned HVAC Maintenance</a></li>
          <li><a href="predictive-maintenance.html" onclick="closeAhiMobileMenu()">Predictive Maintenance</a></li>
          <li><a href="preventative-maintenance.html" onclick="closeAhiMobileMenu()">Preventative Maintenance</a></li>
        </ul>
      </li>
      <li><a href="index.html#support" class="ahi-mobile-nav-link" onclick="closeAhiMobileMenu()">Support</a></li>
    </ul>
    <div class="ahi-mobile-drawer-foot">
      <a href="__CTA_HREF__" class="ahi-mobile-cta" onclick="closeAhiMobileMenu()">Send Enquiry</a>
      <div class="ahi-mobile-contact">
        <a href="tel:093556720">Phone: 09 355 6720</a>
        <a href="mailto:customer.services@ahi-carrier.co.nz">customer.services@ahi-carrier.co.nz</a>
      </div>
    </div>
  </aside>
  <script>
    function toggleAhiMobileMenu() {
      var drawer = document.getElementById('ahi-mobile-drawer');
      var backdrop = document.getElementById('ahi-mobile-backdrop');
      if (!drawer || !backdrop) return;
      var isOpen = drawer.classList.toggle('is-open');
      backdrop.classList.toggle('is-open', isOpen);
      document.body.style.overflow = isOpen ? 'hidden' : '';
    }
    function closeAhiMobileMenu() {
      var drawer = document.getElementById('ahi-mobile-drawer');
      var backdrop = document.getElementById('ahi-mobile-backdrop');
      if (drawer) drawer.classList.remove('is-open');
      if (backdrop) backdrop.classList.remove('is-open');
      document.body.style.overflow = '';
    }
  </script>
'@

$ctaMap = @{
  "index.html"                    = "#request-repair"
  "chiller-maintenance.html"      = "#request-service"
  "planned-hvac-maintenance.html" = "#request-service"
  "predictive-maintenance.html"   = "#request-consultation"
  "preventative-maintenance.html" = "#request-service"
}

foreach ($file in $ctaMap.Keys) {
  $content = Get-Content -Path $file -Raw -Encoding UTF8
  # 1. Inject or replace responsive CSS right before closing </style> (first occurrence in <head>)
  $marker = "    /* ==========================================================================`r`n       AHI RESPONSIVE OVERRIDES"
  if ($content -match "AHI RESPONSIVE OVERRIDES") {
    $startIdx = $content.IndexOf($marker)
    if ($startIdx -lt 0) { $startIdx = $content.IndexOf("/* ==========================================================================`n       AHI RESPONSIVE OVERRIDES") }
    $endIdx = $content.IndexOf("</style>", $startIdx)
    if ($startIdx -ge 0 -and $endIdx -gt $startIdx) {
      $content = $content.Substring(0, $startIdx) + $responsiveCss + "`r`n  " + $content.Substring($endIdx)
    }
  }
  else {
    $content = [regex]::Replace($content, "</style>", ($responsiveCss + "`r`n  </style>"), 1)
  }
  # 2. Replace alert onclick on mobile-menu-trigger
  $content = $content.Replace("onclick=""alert('Menu navigation toggled')""", "onclick=""toggleAhiMobileMenu()""")
  # 3. Inject mobile drawer right before </body>
  if ($content -notmatch "AHI MOBILE NAVIGATION DRAWER") {
    $drawer = $drawerHtmlTemplate.Replace("__CTA_HREF__", $ctaMap[$file])
    $content = $content.Replace("</body>", ($drawer + "`r`n</body>"))
  }
  [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $content, (New-Object System.Text.UTF8Encoding($false)))
  Write-Output "Updated $file"
}
