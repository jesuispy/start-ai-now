# Director's Audit Log — Ottawa Lights

Date: 2026-12-04
Auditor: Builder agent, acting as Reviewer. **This is a self-review**: the same agent built and reviewed the site. No separate reviewer agent took part.

Method: static parsing of `index.html` (HTML/CSS/SVG), WCAG relative-luminance calculations, Hero projection math, and measurements in a local headless Chrome (Playwright) at 17 Hero viewports and further layout, interaction, no-JS, reduced-motion and missing-IntersectionObserver scenarios. No physical devices, external browsers or human testers were used.

## Structural Integrity
Clean. Body order, section order, heading hierarchy, IDs, menu markup, file and SVG byte budgets and the four-job JavaScript scope all conform to their specs (STR-01 to STR-06). No `<footer>`.

## Content and Consistency
**F-02 · Consistency/Visual · The ultrawide crowd was not cropped by the frame. RESOLVED**
- *Location:* `.hero-scene` scale rule; `.hero-left` and `.hero-right` groups in the Hero SVG.
- *Spec:* design-standard.md §4, item 10 ("larger at the edges and cropped by the frame") together with the protected-sky scaling contract. Tests HERO-01 and HERO-02.
- *Evidence:* at 3440×1440 the crowd spanned 444–2999 px of 3440, leaving about 440 px of empty street on each side.
- *Resolution:* the scene's scale factor is now one custom property, `--s` (continuous `clamp(0.55, tan(atan2(…)), 1)`, with 0.88 and 0.60 fallbacks). Each lamp, the tree, each swag bulb and each crowd figure is wrapped in a `g.hx` with its own `--dx` (its distance from x = 800). These groups move horizontally only: `translateX(--dx × (1.12/s − 1.12))`. The swag wires stretch horizontally by `1/s`.
  - The offset is zero when s = 1, so portrait framing is unchanged.
  - No y value changes, so the protected sky is untouched.
  - The figure count stays at 14.
- *Regression check:* the crowd is now cropped at both edges at all 17 viewports (3440×1440: −39 to 3482 px). The sky line still clears at every size: the highest scenery is +2 to +13 px below the 55% line. HERO-01, HERO-02 and STR-06 pass.

No content defects. All 17 copy fields are canonical, every limit is met, and the voice rules hold (CNT-01 to CNT-03).

## Visual Quality
**F-01 · Visual/CSS · The road reflections lacked red and green. RESOLVED**
- *Location:* the lamp groups in the Hero SVG. `g-st-red` and `g-st-green` were defined but never used.
- *Spec:* design-standard.md §4, item 4 (streaks in red, green, gold and amber). Tests HERO-01 and HERO-03.
- *Evidence:* streak uses were amber 11, gold 1, red 0 and green 0.
- *Resolution:* each of the 10 lamps now has a red reflection at x + 5t and a green one at x − 5t, directly below its alternating red-and-green garland and inside the lamp's group, so the reflections move with the pull-in and wide-screen offsets.
- *Regression check:* streak uses are now red 10, green 10, gold 1 and amber 11. The Hero SVG is 33,536 bytes (limit 60,000). HERO-01, HERO-03 and STR-06 pass.

## Interaction and Accessibility
**F-03 · Visual/Accessibility · The Arrival halos could overlap the text column. RESOLVED**
- *Location:* `.arrival-pulse-group` background. The halos had fixed 220 px and 200 px radii.
- *Spec:* design-standard.md §6, Peak (halos "positioned outside the left-anchored text column"). Tests CSS-04 and A11Y-02.
- *Evidence:* at 390×664 the red halo started at 380 px while the text ended at 412 px, overlapping the closing line.
- *Resolution:* the halo radius is now `--halo-r`, equal to the section's bottom padding (96 px under 640 px, 128 px from 640 px). The halos are centred on the bottom edge (red at 92%, blue at 50%, green at 6%). Because the bottom padding always lies below the copy, the halos can't reach the column at any size. The 30% peak and the 1 Hz pulse are unchanged.
- *Regression check:* the gap between the halos and the text is 89–991 px across 10 viewports. CSS-04, MOT-05 and A11Y-02 pass.

## Reviewer Agent Additional Findings
- **Audit-method note (not a site defect).** The analytic contrast model behind A11Y-02 assumes a single light disc behind any point. If two gold discs overlapped at full peak, the theoretical bound would be L = 0.0617, about 7.3:1. That's still within the 0.066 limit, but above the 0.0531 figure the test cites. I also measured rendered pixels behind every heading and text line at 6 viewports, with snow, sparkle and grain excluded as the spec allows and the pulse and approaching glows frozen at their peaks. The worst real background is **L = 0.0347, giving 9.60:1** for body text and **9.26:1** for the closing line, so both the analytic bound and the actual rendering pass.
- **Harness flake (not a site defect).** One MOT-07 run missed the runtime reduced-motion change event after a 200 ms wait. Six repeats all passed. The audit wait is now 600 ms, and the final run passes.
- **Considered and not raised:** the brand link has no visible hover change, because the design standard already makes the wordmark gold (a spec overlap, not a code defect). The child-on-shoulders shape reads as a tall stacked silhouette, which is a matter of taste with no rule behind it.

## Validation Results
Final full run against `sample-output/index.html`: **35/35 PASS**. No console or page errors in any scenario.

| ID | Result | Evidence |
|---|---|---|
| **STR-01** | PASS | external src/href=0, @import/<link>=0, raster refs=0, <footer>=False, form controls other than #menu-toggle=0, content <svg role=img>=1, 1 <style>, 1 inline <script> |
| **STR-02** | PASS | body children: ['a', 'div', 'header', 'main', 'script']; main sections: ['top', 'street', 'crowd', 'lights', 'arrival'] |
| **STR-03** | PASS | h1=1, h2=4, all tabindex=-1; 26 unique ids; fragment targets ['#arrival', '#crowd', '#lights', '#main', '#street', '#top'] all exist; nav#site-nav |
| **STR-04** | PASS | html lang=en; header sibling order [('input', 'menu-toggle'), ('label', 'menu-toggle'), ('nav', 'site-nav')]; 5 decorative svgs aria-hidden; all decorative layers aria-hidden; hero aria-label exact |
| **STR-05** | PASS | inline style attrs=0; JS style writes/DOM creation/timers=none; longest non-generated line ok=True; JS jobs: reveal, active-beat IO, heading focus, menu (each in its own try/catch) |
| **STR-06** | PASS | index.html 93646 B (<1,000,000); hero svg 37351 B (<=60,000); star 196 B; grain data URI 340 B; network URLs: none (only the SVG xmlns namespace string inside the grain data URI) |
| **CNT-01** | PASS | 17 fields compared after decoding/whitespace collapse; mismatches=none; <main> visible text == canonical concatenation: True |
| **CNT-02** | PASS | title 53 ch; description 99 ch/1 sentence; alt 23w; headline 7w; sub 16w; street 47w [16, 16, 15]; crowd 43w [10, 11, 11, 11]; lights 41w [10, 11, 10, 10]; arrival 35w [7, 6, 6, 6, 5, 5]; closing 9w; narrative total 211w |
| **CNT-03** | PASS | banned words/!/quotes: none; required details missing: none; Arrival weather words: ['snow'] (first sentence starts 'Snow'); second person in every body; float never arrives (closing: glow 'draws nearer'); slow weather verbs slumps/hangs/settles, lively Christmas verbs spills/blaze/rings |
| **CSS-01** | PASS | 19 :root props True; literal hex outside :root: none; rgba literals: ['rgba(120, 140, 160, 0.06)', 'rgba(120, 140, 160, 0.10)', 'rgba(6, 9, 15, 0.40)']; svg colour attributes with hex: 0; --vis-count role played by .bulbs --n (non-root) |
| **CSS-02** | PASS | fonts=True; h1=True; h1 glow=True; h2=True; body 18/20=True; sub=True; closing=True; star=True; pill=True; 60ch=True; no bold=True |
| **CSS-03** | PASS | z-index values used [-1, 0, 1, 2, 3, 4, 5, 6, 7, 100] (root layers 0-7,100; -1 = scrim inside text block, 1/2 = bulbs/panel inside header); section/main/.narrative-wrap/.atmosphere create no contexts=True; sections overflow: clip; fixed layers overflow: hidden; shadows/backdrop/blend: none |
| **CSS-04** | PASS | scrim inset -64/-48, 55% night-deep, two 48 px masks intersected; bokeh x-centres ['-6', '98', '12', '104', '20', '82', '-10', '90']% (outside 25-75%); 8 per section, 4 under 768 px; Street 3 amber glows @28%; Lights .column-wash gold 22% + red 18% centred at 72-78% of column height; Arrival halos (radius = bottom padding) clear the text column at every size, gap px: 320x568:89, 390x664:191, 390x844:371, 639x500:112, 640x500:122, 768x1024:583, 1024x600:147, 1440x700:251, 1440x900:451, 3440x1440:991 |
| **LAY-01** | PASS | all 17 viewports: header 64 px; side padding 24/32 px and section padding 96/128 px switch at 640; hero height = max(vh-64, 720); scroll-margin-top 64 px; CTA 50 px tall; mobile rows [48] px; horizontal overflow 0.  |
| **HERO-01** | PASS | viewBox/preserveAspectRatio exact; 1 filter(s), Gaussian only; only ['.hero-horizon-glow'] animates (opacity, 8 s); 14 silhouettes, 3 red toques, 1 green scarf, 1 child; 10 lamps (5/side) with garlands; 3 swags; 24 bokeh; 20 amber windows + clock tower; float with sleigh at (800, 612); tree in left third (x=440) with gold star; no whole-image fade |
| **HERO-02** | PASS | Measured in headless Chrome at 17 viewports (R_hero 0.444 to 2.52): foreground min top >= 55% line and CTA bottom <= 55% line everywhere; key subjects (tree, both lamp rows, swags, both crowd groups, float) in frame. Rows (w,h,R_hero,line,minTop,ctaBottom): 320x640 R0.44 396/406/371 crowd[-283, 605], 320x568 R0.44 396/406/365 crowd[-283, 605], 360x780 R0.50 396/406/320 crowd[-263, 625], 390x844 R0.50 429/439/325 crowd[-285, 677], 667x375 R0.93 396/406/304 crowd[-318, 986], 844x390 R1.17 396/406/329 crowd[-229, 1075], 768x1024 R0.80 528/541/369 crowd[-356, 1126], 1024x768 R1.42 396/406/371 crowd[-139, 1165], 1280x720 R1.78 396/406/367 crowd[-11, 1293], 1366x768 R1.90 396/398/371 crowd[-13, 1380], 1440x900 R1.72 460/471/381 crowd[-36, 1478], 1536x864 R1.92 440/442/378 crowd[-14, 1552], 1900x1080 R1.87 559/561/396 crowd[-17, 1919], 1920x1080 R1.89 559/561/396 crowd[-18, 1940], 1990x1000 R2.13 515/517/389 crowd[-20, 2012], 2560x1080 R2.52 559/561/396 crowd[-29, 2591], 3440x1440 R2.50 757/760/424 crowd[-39, 3482] |
| **HERO-03** | PASS | reflection streak uses {'red': 10, 'green': 10, 'gold': 1, 'amber': 11}; parade glow: amber core (.7) -> red edge + green/blue haze ellipses; each lamp/tree/float reflection rect shares its light's x-centre; rims face the glow (left figures rim on right, right figures mirrored); 24/24 bokeh in lower 45%, r 6-40, opacity .25-.55 |
| **BULB-01** | PASS | 112 static <i> bulbs (112x32=3584 px >= 3440); 1 px gold wire; 1 px thread, core 8 px --bulb 16 px below wire; halo 20 px radial at 45% (separate ::before layer); 64/32 px fixed steps; panel z 2 over bulbs z 1 |
| **BULB-02** | PASS | no-JS full mix 6s; spark 9s gold/amber; glow 8s gold/amber/red; quicken 6s red/gold/green; lift 4s red/green/blue/gold; peak 3s red/green/blue/gold/amber; beat rules change only --c/--T, switch-on animation is on .bulbs i and never re-declared per beat |
| **MOT-01** | PASS | visible bulbs / first start / last finish (ms): 320px:5/400/2000, 360px:6/400/2000, 390px:7/400/2000, 414px:7/400/2000, 600px:10/400/2000, 639px:10/400/2000, 640px:10/400/2000, 767px:12/400/2000, 768px:24/400/1947, 800px:25/400/2000, 1024px:32/400/2000, 1280px:40/400/2000, 1366px:43/400/1943, 1440px:45/400/2000, 1600px:50/400/1975, 1920px:60/400/1979, 2560px:80/400/1939, 3440px:108/400/2000; strictly increasing left-to-right; offscreen bulbs capped at the last visible start; switch-on declared once on .bulbs i (beat rules never touch it) |
| **MOT-02** | PASS | 4 phase groups --k 0..3 -> delay 2s - k*T/4 (offsets 0, -T/4, -T/2, -3T/4 after switch-on); halo .85->1->.85 ease-in-out; core (::after) never animated |
| **MOT-03** | PASS | far 2px slush-light .35 28s / mid 3px text .60 20s / near 5px text .90 14s static blur(1px); near hidden <768; far/mid tile width doubled <768 (2x area, same vertical period); 0% and 100% share x=0, y = one tile; drift 18/24/30 px |
| **MOT-04** | PASS | counts [6, 8, 10, 12] (3/4/5/6 under 768 px); 3-4 px --bulb; cycles ['2.6', '3.1', '3.6'] s; positioned in the top/bottom padding bands (<=88 px from edge, outside the text column); animation only via body[data-beat] selector, so none without JS |
| **MOT-05** | PASS | .arrival-pulse-group: gold 22% + red/blue/green 30% halos, opacity 1->.88->1 every 1 s ease-in-out; separate .approach layer: 180/240/200 px at 45/50/55%, 14 s, delays 0/4.5/9 s, scale .5->1.2, opacity peak .25, transform/opacity only |
| **MOT-06** | PASS | hero entrance 1200 ms, staggered 0/200/400 ms; reveal opacity + 16 px translateY 600 ms var(--ease), once (never re-hidden); hover/menu 200 ms var(--ease) |
| **MOT-07** | PASS | reduce: bulbs 0.92 (halo 1, not compounded), hero glow 0.92, pulse group 0.92, approaching discs 0.23, sparkles hidden, snow none, scroll-behavior auto, elements still animating 0 / transitioning 0, narrative opacity ['1']; runtime reduce -> class 'motion-reduced', copy 1,1,1,1; motion restored -> hero entrance none, switch-on none (no replay), halo loop bulb-breathe resumes |
| **NAV-01** | PASS | nav 'Lights' click -> hash #lights, section top 64.0 px (under 64 px header), focus H2:Light in the fog, copy forced visible, outline solid rgb(242, 182, 90) 4px; brand -> H1:#top; CTA -> H2:The sidewalk:#street; native href/history kept (no preventDefault); settle = scrollend or stable rAF frames (<=2 s), cancelled by wheel/touch/key/mouse |
| **NAV-02** | PASS | role=button aria-controls=site-nav aria-expanded=false, unchecked at init; closed panel visibility hidden, Tab order closed: ['skip-link', 'brand', 'menu-toggle', 'hero-cta']; Enter -> [True, 'true'], Enter again -> False, Space -> [True, 'true'] (single toggle each); open panel first Tab -> Start; Escape -> [False, 'menu-toggle']; link tap closes panel and focuses 'Moving together'; label 44 px tall; open panel paints over bulbs=True |
| **NAV-03** | PASS | open + focused toggle, resize 390->1024: checked=False expanded=false focus=brand, Menu display none; focused desktop link, resize to 390: checked=False focus=menu-toggle |
| **NAV-04** | PASS | scrolled into each section: {'top': 'spark', 'street': 'glow', 'crowd': 'quicken', 'lights': 'lift', 'arrival': 'peak'}; line exactly on #crowd top -> quicken (next section owns equality); deep link #arrival on load -> peak; 1 px IO strip at round(0.4*vh) rebuilt on resize + passive scroll reconciliation |
| **NAV-05** | PASS | JS disabled: data-beat=None, narrative opacity ['1'], bulbs --T=6s full mix (bulb 1 #E0313F), sparkle none, snow snow-fall, aria-current count 0; label opens CSS menu (visible); link jumps to #lights at 64 px and panel stays visible |
| **NAV-06** | PASS | IntersectionObserver deleted before load: narrative opacity ['1'], reveal-ready=False; menu enhanced (role=button); heading focus still works ('At the corner'); beat still tracked by scroll reconciliation (peak); page errors: none |
| **A11Y-01** | PASS | landmarks header/nav[aria-label=Primary]/main; desktop Tab order ['skip-link:Skip to conten', 'brand:Ottawa, 6 PM', 'A:Start', 'A:Street', 'A:Crowd', 'A:Lights', 'A:Parade', 'hero-cta:Keep walking']; Menu accessible name from <label> ('Menu'); hero svg role=img + aria-label; focus ring 2px solid --amber-bright, offset 4px on links, label (via :focus-visible + label), headings (h1/h2:focus) and main |
| **A11Y-02** | PASS | worst continuous composite L_bg=0.0492 (<=0.0531<=0.066); --text: {'Street': 8.57, 'Crowd': 9.83, 'Lights': 8.19, 'Arrival': 8.65}; closing --bulb 8.34:1; hero sky at 55% line L=0.0491 -> CTA 8.20:1, CTA hover 4.91:1, subheadline 5.08:1; brand 5.20:1, nav 6.54:1 on evergreen; focus ring 4.67:1 (evergreen) / 10.54:1 (night-deep) |
| **A11Y-03** | PASS | 320x568: horizontal overflow 0, clipped text elements 0; 200% zoom of 1280x720 (640x360 CSS px): overflow 0, hero grows to 720 px and CTA ends at 299 px (<= 55%); no hover-only info, no focus traps (Escape/Tab leave the panel) |

## Status
**Complete & Verified.** All 35 acceptance tests pass with zero open defects. The page is ready for human browser preview.

### Fidelity to PRD.md
The site still matches the PRD's identity: one Ottawa sidewalk at 6:00 pm in December. The weather stays muted and constant (navy sky, haze, three layers of wet snow, grain, vignette), while everything Christmas is saturated and lit. Colour, bulb tempo (9, 8, 6, 4, 3 s) and sentence length build from Spark to Peak, and the copy stops just before the float arrives. The fixes made the illustration more faithful to that brief, with fuller wet-street reflections and a crowd that fills even ultrawide screens. The page is fully readable, without pop-ups or kitsch, and works without JavaScript and with reduced motion. It's a single offline file under 1 MB.
