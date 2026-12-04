# Ottawa Lights — Acceptance Test Suite

Read with `CLAUDE.md`, `PRD.md`, `content-model.md`, `site-contract.md`, and `design-standard.md`.

Every check in this document is designed to be **directly executable and verifiable** by the building and auditing agent against `index.html` using HTML/CSS/SVG parsing, Hero-box geometric projection math, WCAG relative luminance calculations, and JavaScript logic tracing.

Every test produces a definitive **PASS** or **FAIL** result with concrete evidence. Do not invent test results or include checks that cannot be run in the execution environment.

---

## 1. Structure & Asset Budgets

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **STR-01** | `CLAUDE.md`; `site-contract.md` §1 | Single `index.html` file with embedded CSS/JS and one inline content `<svg>`; no external stylesheets, scripts, fonts, raster images, backend calls, extra pages, `<footer>`, or forms other than `#menu-toggle`. |
| **STR-02** | `site-contract.md` §1 | Exact `<body>` child sequence: skip link (`a[href="#main"]`), decorative container (`div[aria-hidden="true"]`), `<header>`, `<main id="main" tabindex="-1">` (followed by `<script>`). `<main>` contains only the five `<section>` elements in exact order: `#top`, `#street`, `#crowd`, `#lights`, `#arrival`. |
| **STR-03** | `site-contract.md` §1–2 | Exactly one `<h1>` (Hero headline) and four `<h2>` elements (one per narrative section), all with `tabindex="-1"`. All IDs are unique, fragment links match existing targets, and `<nav>` has `id="site-nav"`. |
| **STR-04** | `site-contract.md` §3–4 | `<html lang="en">` set; inside `<header>`, `#menu-toggle`, `label[for="menu-toggle"]`, and `nav#site-nav` appear in exact sibling order; decorative container and all non-content SVGs have `aria-hidden="true"`; Hero `<svg>` has `role="img"` and exact `aria-label`. |
| **STR-05** | `CLAUDE.md`; `site-contract.md` §3 | Clean, readable, unminified source; zero inline `style` attributes; JavaScript implements strictly the four permitted jobs (reveal, active beat observer, post-scroll heading focus, mobile menu enhancement) with zero decorative DOM creation or inline style writes. |
| **STR-06** | `PRD.md` §4; `site-contract.md` §3 | Works completely offline with zero external URLs; total `index.html` UTF-8 size < 1,000,000 bytes; Hero inline `<svg>` ≤ 60,000 UTF-8 bytes; each decorative SVG (star, grain data URI) ≤ 2,000 UTF-8 bytes. |

---

## 2. Content & Voice Fidelity

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **CNT-01** | `content-model.md` Canonical Copy | Every decoded text field (`title`, `description`, `skipLinkLabel`, `brand`, `navLinks`, `menuLabel`, `heroImageAlt`, `headline`, `subheadline`, `primaryCta`, all four headings/bodies, and `closingLine`) matches the canonical table verbatim, with zero extra visible copy. |
| **CNT-02** | `content-model.md` Limits | Verify exact counts: `title` ≤ 60 chars; `description` 1 sentence ≤ 155 chars; `brand` ≤ 20 chars; `navLinks` 1 word each ≤ 8 chars; `heroImageAlt` 1 sentence, 15–25 words; `headline` ≤ 8 words; `subheadline` 1 sentence ≤ 20 words; `primaryCta` ≤ 4 words; headings 1–4 words; `Street` 40–70 words (14–20/sentence); `Crowd` 40–70 words (10–14/sentence); `Lights` 40–70 words (8–12/sentence); `Arrival` 30–60 words (4–8/sentence); `closingLine` 1 sentence ≤ 12 words; total visible narrative copy < 350 words. |
| **CNT-03** | `content-model.md` Voice | Verify second person, present tense, paired weather (slow/heavy verbs) and Christmas (lively verbs) details per section, mandatory sensory details (including `"Snow"` as the sole weather word in `Arrival`'s first sentence), ending before the float arrives, and zero exclamation marks, quoted carols, brand names, or stock holiday clichés. |

---

## 3. Colour Tokens, Typography & Layout

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **CSS-01** | `design-standard.md` §1 | `:root` defines the exact 19 approved custom properties; all authored colours derive from tokens except the two approved atmospheric RGB gradients (haze and vignette) and neutral SVG turbulence noise; zero `#FFFFFF`, `#000000`, or unapproved literal hex values. |
| **CSS-02** | `design-standard.md` §2–3 | Local Georgia and Avenir Next/system font stacks only; exact sizes, weights, line-heights, letter-spacing, `h1` gold text-shadow, 12 px gold 4-point star SVGs 8 px from wordmark and `<h2>`s, pill CTA styling, and `60ch` left-anchored narrative columns (with Hero alone centred at `48rem` max-width). |
| **CSS-03** | `design-standard.md` §5; `site-contract.md` §3 | Root stacking layers sit strictly at `z-index` `0, 1, 2, 3, 4, 5, 6, 7, 100`; `<main>`, `<section>`, `.atmosphere`, and `.narrative-wrap` create no stacking contexts; sections use `overflow: clip` and fixed decorative layers use `overflow: hidden`; no drop-shadow boxes, backdrop-blur, or blend modes. |
| **CSS-04** | `design-standard.md` §5–6 | Narrative blocks carry a 55% `--night-deep` scrim (`inset: -64px -48px`) feathered by intersecting 48 px linear-gradient masks; 8/4 bokeh discs per section positioned in outer quarters/edges of the text column; `Street` wash has three 28% `--amber` window glows; `Lights` has `--gold` (22%) and `--red` (18%) parade gradients scoped inside `.narrative-wrap` (`.column-wash`) centred near the lower half of the text block; `Arrival` RGB halos are positioned outside the left-anchored text column. |
| **LAY-01** | `design-standard.md` §3; `site-contract.md` §3 | 64 px sticky header; 24 px / 32 px side padding at `< 640 px` / `≥ 640 px`; `96 px` / `128 px` vertical padding; section `min-height: calc(100svh - 64px)`; Hero `min-height: max(calc(100svh - 64px), 720px)`; `scroll-margin-top: 64px`; CTA ≥ 44 px tall; mobile menu rows 48 px; no horizontal document overflow. |

---

## 4. Hero Illustration & Hero-Box Projection Math

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **HERO-01** | `design-standard.md` §4 | Inline `<svg>` uses `viewBox="0 0 1600 900"`, `preserveAspectRatio="xMidYMax slice"`, `role="img"`, ≤ 60,000 UTF-8 bytes, ≤ 3 Gaussian blur filters, no whole-image fade, and animates opacity only on `.hero-horizon-glow` (8 s). Master layout includes vanishing point `(800, 612)`, sky gradient, skyline with ~20 `--amber` windows and clock tower, `--slush` wet street with 45% vertical reflections, distant lit float with sleigh, left-third tree with gold star, 5 lamp posts per side with garlands, 3 overhead swags, 24 radial-gradient bokeh circles in the lower 45%, and 14 walking silhouettes with inward gold rim lighting, 3 `--red` toques, 1 `--green` scarf, and 1 child on shoulders. |
| **HERO-02** | `design-standard.md` §4 | Verify analytically using **Hero box dimensions** $H_{\text{hero}} = \max(H - 64, 720)$ and $R_{\text{hero}} = W / H_{\text{hero}}$ across mobile, desktop, short-height (`1900×1080`, `1990×1000`, `1280×784`), and ultrawide (`3440×1440`, $R_{\text{hero}} = 2.50$) cases that: (1) all foreground peaks and lamp halos satisfy $y_{\text{scaled}} = 900 - s(900 - y_m) \ge y_{55} = 900 - 720 / R_{\text{hero}}$, keeping the upper 55% open sky completely clear; (2) portrait media queries (`11/10` and `2/3`) converge outer tree, lamp, swag, and crowd groups toward $x = 800$ so all key subjects remain visible; and (3) Hero text + CTA fit inside the upper 55% sky. |
| **HERO-03** | `design-standard.md` §4 | Verify parade glow combines amber core, red edge, and green/blue haze; wet reflections align vertically beneath their light sources; crowd rim lighting faces `(800, 612)`; bokeh opacity spans 25–55% with radii 6–40 px in the lower 45% only. |

---

## 5. Header Bulbs, Motion & Reduced Motion

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **BULB-01** | `design-standard.md` §3, §5 | 1 px `--gold` wire along header bottom edge; bulbs hang 16 px below wire at fixed `64 px` spacing (`< 768 px`) and `32 px` spacing (`≥ 768 px`) with 8 px `--bulb` core and separate 20 px radial-gradient halo (45% max opacity); 112 static bulbs cover `320 px` to `3440 px+` with no gaps; open mobile menu panel (`z-index: 2`) paints above bulbs (`z-index: 1`). |
| **BULB-02** | `design-standard.md` §6 | Verify beat colour patterns and cycles: no-JS default (full mix, 6 s), `spark` (gold/amber, 9 s), `glow` (gold/amber/red, 8 s), `quicken` (red/gold/green, 6 s), `lift` (red/green/blue/gold, 4 s), `peak` (red/green/blue/gold/amber, 3 s), without restarting switch-on on beat changes. |
| **MOT-01** | `design-standard.md` §7 | Verify responsive `--vis-count` width bands distribute visible bulb switch-on from `400 ms` to `2000 ms` (`±100 ms`) monotonically left-to-right once at stylesheet load, without offscreen bulbs stretching the visible duration or replaying on beat change/resize. |
| **MOT-02** | `design-standard.md` §7 | Verify four phase groups (`4n+1` to `4n+4`) offset by `0`, `-0.25T`, `-0.5T`, `-0.75T` animate halo opacity `0.85 → 1 → 0.85` with `ease-in-out` while cores remain steady after switch-on. |
| **MOT-03** | `design-standard.md` §5 | Three CSS snow layers: far (`2 px`, `--slush-light`, `0.35`, `28 s`), mid (`3 px`, `--text`, `0.60`, `20 s`), near (`5 px`, `--text`, `0.90`, `1 px` static blur, `14 s`); near layer hidden `< 768 px` and far/mid density halved via `2×` tile area; matching `0%` and `100%` horizontal drift (`≤ 30 px`) with linear vertical tile loop. |
| **MOT-04** | `design-standard.md` §6 | Sparkle counts `6 / 8 / 10 / 12` on Street / Crowd / Lights / Arrival (halved `< 768 px`), `3–4 px` `--bulb` dots placed outside narrative text columns, staggered cycles `≥ 2.4 s`, gated strictly by `body[data-beat]` so only the active section animates and zero sparkles run without JS. |
| **MOT-05** | `design-standard.md` §6 | Arrival `.arrival-pulse-group` pulses `0.88–1.0` at `1 Hz` (`ease-in-out`) separately from bokeh and the three staggered (`4.5 s`) `14 s` approaching radial discs (`180 / 240 / 200 px` at `45% / 50% / 55%`, scaling `0.5 → 1.2`, peaking at `0.25` opacity, `transform`/`opacity` only). |
| **MOT-06** | `design-standard.md` §7; `site-contract.md` §3–4 | Hero entrance fades in over `1200 ms` with `200 ms` stagger; section narrative reveal transitions `opacity` and `16 px` translateY over `600 ms` once; hover/menu transitions `200 ms` with `var(--ease)`. |
| **MOT-07** | `design-standard.md` §7; `site-contract.md` §4 | Under `prefers-reduced-motion: reduce`, all animations, transitions, and smooth scrolling are disabled; text is immediately visible; bulbs and glow groups hold at `0.92` opacity once (non-compounded); approaching discs hold at `0.23`; sparkles are hidden; `html.motion-reduced` prevents one-off entrance replay if motion is restored mid-session. |

---

## 6. Interaction, Navigation & Accessibility

| ID | Governing Rule | Pass Condition & Verification Method |
| --- | --- | --- |
| **NAV-01** | `site-contract.md` §3–4 | Skip link targets `#main`; brand, 5 nav links, and CTA preserve native fragment navigation and history; JS reveals destination block immediately, closes mobile menu, and focuses destination heading (`preventScroll: true`) after `scrollend` or bounded `requestAnimationFrame` settlement (cancelled on user scroll/key interruption). |
| **NAV-02** | `site-contract.md` §3–4 | On mobile (`< 768 px`), `#menu-toggle` exposes `role="button"`, `aria-controls="site-nav"`, and synced `aria-expanded`; Enter and Space each toggle once; Escape closes open panel and returns focus to `#menu-toggle`; closed nav links are `visibility: hidden` (unfocusable); desktop (`≥ 768 px`) hides toggle and displays inline links. |
| **NAV-03** | `site-contract.md` §4 | Crossing `768 px` via `matchMedia` resets `#menu-toggle` to unchecked (`aria-expanded="false"`) and transfers focus cleanly if the previously focused control becomes hidden (`#menu-toggle` → `.brand` on desktop; hidden `.nav-link` → `#menu-toggle` on mobile). |
| **NAV-04** | `site-contract.md` §3–4 | Single `IntersectionObserver` plus passive scroll/resize/hash reconciliation evaluates target line `y = clamp(round(0.4 * vh), 0, vh - 1)`, assigning ownership where `top <= y < bottom` (next section at equality), setting `aria-current="true"` on the single active nav link and `body[data-beat]` (`spark`, `glow`, `quicken`, `lift`, `peak`). |
| **NAV-05** | `site-contract.md` §4 | With JS disabled, all text is visible from load, fragment links jump natively, CSS `#menu-toggle:checked ~ .site-nav` opens/closes via label/Space, and full-mix 6 s header lights and CSS snow/washes operate normally. |
| **NAV-06** | `site-contract.md` §4 | If `IntersectionObserver` is unavailable or throws, `try/catch` isolation leaves all narrative text visible while menu and post-scroll heading focus enhancements still initialize. |
| **A11Y-01** | `site-contract.md` §1, §3–4 | Verified semantic landmarks (`header`, `nav[aria-label="Primary"]`, `main`), accessible names on `#menu-toggle` (`"Menu"`) and Hero `<svg>`, `aria-hidden="true"` on decorative layers/SVGs, and `2px solid var(--amber-bright)` focus outlines with `4px` offset across all interactive elements and headings. |
| **A11Y-02** | `design-standard.md` §1, §5 | Exact WCAG 2.x sRGB relative luminance computation across continuous background layers under the 55% `--night-deep` scrim confirms worst-case background luminance **≤ 0.066** (`Lights`: $L_{\text{bg}} = 0.0531 \implies$ `7.89:1` with `--text` $L = 0.763$ and `7.61:1` with `--bulb` $L = 0.734$; `Arrival`: $L_{\text{bg}} = 0.0522 \implies$ `7.96:1` with `--text` and `7.68:1` with `--bulb`), exceeding `7:1` for body text and `4.5:1` for closing line, subheadline (`8.7:1`), brand (`5.16:1`), nav/menu (`6.47:1`), and CTA (`6.47:1` default, `7.3:1` hover/focus), with `--amber-bright` focus outlines (`4.70:1` on `--evergreen`, `10.80:1` on `--night-deep`) exceeding `3:1`. |
| **A11Y-03** | `PRD.md` §3–4; `site-contract.md` §3 | Responsive layout supports 320 px width through 200% zoom with zero keyboard traps, zero clipped text, and zero hover-only information. |