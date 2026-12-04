# Site Contract: Ottawa, 6:00 PM, On the Way to the Parade

Revision: v3. Read with CLAUDE.md and acceptance-tests.md; supersedes v2.

Static single page. HTML, CSS, and minimal vanilla JavaScript only. No forms (the standalone menu checkbox is permitted), backend, authentication, database, or external requests. Content, navigation, and the hero image work with JavaScript disabled.

Shared vocabulary: **Weather register** (muted, slow) and **Christmas register** (lively, saturated). Energy arc: **Spark** (Hero), **Glow** (Street), **Quicken** (Crowd), **Lift** (Lights), **Peak** (Arrival). All colour, tempo, and size values are in design-standard.md.

## 1. Page Structure

Order in the document:

1. **Skip link** — Lets keyboard users jump past the header to the main content.
2. **Header** — Keeps every section directly reachable from desktop nav or via mobile Menu, and keeps a string of Christmas lights on screen at all times.
3. **Hero (Spark), `#top`** — Strikes with one image of a lit-up snowy Ottawa street at dusk, so the visitor knows the season and the occasion at a glance.
4. **Street (Glow), `#street`** — Puts the visitor on the wet, slushy sidewalk, with the first Christmas glow.
5. **Crowd (Quicken), `#crowd`** — Shows people moving toward the parade, steps quickening, Christmas in their clothes, hands, and voices.
6. **Lights (Lift), `#lights`** — Lifts the page as strings of coloured lights turn the fog to colour.
7. **Arrival (Peak), `#arrival`** — Reaches the edge of the parade, where the music arrives, and stops at the moment before the first float.

Page rules:

- Body order: skip link, decorative layers container, `<header>`, `<main id="main" tabindex="-1">`. No footer.
- `<main>` holds one `<section>` per walk entry (Hero to Arrival), in order, each with its `id` above.
- One `<h1>` (Hero headline) and one `<h2>` per later section. Every section heading has `tabindex="-1"`.
- The decorative layers container is `aria-hidden="true"`; its children are siblings; the container itself creates no stacking context. Individual fixed/decorative layers may create their prescribed contexts (see Build Notes).

## 2. Content Inventory

Canonical text is in content-model.md; this inventory describes fields, not alternate copy.

Voice (all fields): second person, present tense, concrete and sensory; every body pairs at least one weather detail with at least one Christmas detail; quiet at the start and quickening toward Arrival; excitement shown, never announced; no exclamation marks, no real event facts, route directions, or statistics (fictional time/place and internal CTA are permitted). No stock holiday phrases. Visible copy from Hero headline to Arrival closing line is under 350 words (navigation labels and alt text excluded). Per-section sentence lengths and detail banks are in content-model.md.

### Page Meta

Purpose: Identify the page.

Content:

- title — string; max 60 characters; names place, moment, and the Christmas parade
- description — string; one sentence; max 155 characters

### Header

Purpose: Navigate to any section and carry the Christmas lights.

Content:

- skipLinkLabel — fixed string: "Skip to content"; target `#main`
- brand — string; max 20 characters; links to `#top`
- navLinks — five links, one word each, max 8 characters: Start (`#top`), Street (`#street`), Crowd (`#crowd`), Lights (`#lights`), Parade (`#arrival`)
- menuLabel — fixed string: "Menu"; under 768 px only

### Hero

Purpose: Strike with the image and the proposition, and pull the visitor into the walk.

Content:

- heroImage — inline SVG with `role="img"`; its `aria-label` is heroImageAlt; composition per design-standard.md §4
- heroImageAlt — string; one sentence; 15 to 25 words; starts with the scene
- headline — string; eight words maximum; carries cold, Christmas, and momentum
- subheadline — string; one sentence; 20 words maximum; adds 6:00 pm, Ottawa, December, and the Christmas parade without repeating the headline
- primaryCta — label (four words maximum, a verb of movement, e.g. "Follow the lights") and section target (`#street`)

### Street

Purpose: Ground the visitor in the weather and the sidewalk, and plant the first Christmas glow.

Content:

- heading — string; 1 to 4 words; names the setting
- body — paragraph; 40 to 70 words; the ground and the weather, plus a wreath, lit window, or lights over a doorway

### Crowd

Purpose: Show shared movement toward the parade and start the pace.

Content:

- heading — string; 1 to 4 words
- body — paragraph; 40 to 70 words; people moving the same way, steps quickening; breath and wool, red toques, mittens, hot chocolate steam, children on shoulders

### Lights

Purpose: Lift the page into warmth and anticipation.

Content:

- heading — string; 1 to 4 words
- body — paragraph; 40 to 70 words; fog and wet air turned to colour by strings of Christmas lights

### Arrival

Purpose: Reach the peak and stop at the brink of the parade.

Content:

- heading — string; 1 to 4 words
- body — paragraph; 30 to 60 words; reaches the edge of the parade; one weather word in the first sentence; a drum, a brass band, and sleigh bells described in words only
- closingLine — string; one sentence; max 12 words; the moment before the first float; ends on anticipation, not resolution

## 3. Behaviour Spec

### Navigation

- The header is sticky: `position: sticky; top: 0`, in normal flow before `<main>`, 64 px tall at every width, solid evergreen, `z-index: 100`. Content never sits underneath it at load.
- Brand: links to `#top`. Links: Start, Street, Crowd, Lights, Parade, in that order, to `#top`, `#street`, `#crowd`, `#lights`, `#arrival`.
- Wide layout (from 768 px): brand on the left, links in a row on the right, 32 px apart.
- Narrow layout (under 768 px): brand on the left and a Menu button on the right. The button opens a panel under the header with the five links stacked in 48 px rows, full width.
- Menu markup: inside the header, in this order and as siblings: a visually hidden checkbox (`#menu-toggle`), a `<label for="menu-toggle">` styled as the button, then the `<nav>`. The panel shows with `#menu-toggle:checked ~ nav`. `#menu-toggle:focus-visible + label` gets the standard focus outline (2 px `--amber-bright`, 4 px offset).
- Active link: the link for the section currently on screen shows `aria-current="true"`, gold text, and a 2 px gold underline. Without JavaScript there is no active state.
- Tab order: skip link, brand, mobile Menu toggle, then five links only when the mobile panel is open (desktop: five links directly after brand), then Hero CTA. Headings are programmatically focusable, not sequential tab stops. All focus states use a 2 px `--amber-bright` outline with 4 px offset.
- Clicking a nav link, the brand, or the Hero CTA jumps to the section (smooth scroll) and, with JavaScript, moves focus to that section's heading with `focus({ preventScroll: true })`. On narrow screens it also closes the menu panel.
- With JavaScript, Enter and Space both toggle the Menu; Escape closes the panel and returns focus to the checkbox.
- Without JavaScript, links still jump to their sections; on narrow screens Space toggles the Menu (Enter does not), and the open panel stays open after a link tap until the Menu is toggled again.

### Scroll

- Native scrolling only; no scroll-jacking, snap, or parallax.
- `scroll-behavior: smooth` applies only under `prefers-reduced-motion: no-preference`; reduced motion jumps instantly.
- `scroll-margin-top: 64px` on every section, so a section's top lands directly under the header.
- Hero minimum height is `max(calc(100svh - 64px), 720px)`; every other section's minimum height is `calc(100svh - 64px)`. Narrative text columns are capped at 60ch; Hero has its separate 48rem cap.
- The Hero image scrolls with the page; it is not fixed.
- Section text fades up (opacity and a small vertical translate) once as it enters the viewport. Without JavaScript, text is visible from load.
- The active section is the one containing the horizontal line at 40% of the viewport height. It sets the nav link state and the `data-beat` attribute on `<body>` (`spark`, `glow`, `quicken`, `lift`, `peak`), which controls the header's string-light colour and tempo and starts that section's sparkle.

### Hover and Focus States (by element type)

- **Nav links and brand:** on hover and focus, text moves to gold; 200 ms ease; no movement or scale.
- **Menu button:** on hover and focus, a gold underline appears; open state is shown by a 2 px gold underline.
- **Menu panel links:** same as nav links, with a 48 px row height.
- **CTA:** on hover and focus, text warms to amber and a soft glow appears around it, like a lit window; 200 ms ease; no movement or scale.
- **Hero image, headings, and body text:** no hover state.
- **Decorative layers:** non-interactive, with `pointer-events: none`.
- **Touch:** no hover-only information; links and the CTA show a pressed state (slightly dimmed) on tap.

### Mobile Layout

- Two breakpoints, both `min-width`: **640 px** (type and spacing) and **768 px** (wide header). The design is built mobile-first.
- Single column at all widths; side padding is 24 px under 640 px and 32 px from 640 px.
- Header under 768 px uses the Menu button and panel (above); the panel is at most `100svh - 64px` tall and scrolls if needed.
- Hero: the image fills the first screen, framed around the vanishing point per design-standard.md §4; headline, subheadline, and CTA stack in the sky area, centred horizontally, and the CTA's bottom edge sits at or above 55% of the Hero's height; the CTA is at least 44 px tall.
- Body text is at least 18 px on mobile; heading sizes scale with `clamp()`.
- Far/mid snow density, sparkle count, and bulb density are halved on mobile; near snow is absent (bulbs every 64 px); the page stays under 1,000,000 UTF-8 bytes.

### Transitions and Animations

- **Hero image:** painted at load with no fade. The glow at its vanishing point breathes slowly.
- **Hero entrance:** headline, subheadline, and CTA fade in over about 1.2 seconds, staggered by 200 ms.
- **Lights switch on:** the header's visible bulbs light one after another from left to right, once, over 1.6 seconds starting 400 ms after load; after that they breathe in four phase groups. This is the only sequential light motion; no looping chase or blink.
- **Section reveal:** one fade-up per section, 600 ms ease-out, played once.
- **Tempo by section:** the bulb breathing cycle and colour change with the body's `data-beat` value (9 s, 8 s, 6 s, 4 s, 3 s); each section also has its own colour wash. Exact values are in design-standard.md §6.
- **Arrival peak:** a soft pulse at 1 Hz in the light (low amplitude) and three soft radial-gradient parade glows drift toward the visitor and fade; transform and opacity only.
- **Bokeh:** each section from Street to Arrival has 8 static bokeh discs (4 on mobile) beside the text column, in the beat's colours; values in design-standard.md §5.
- **Sparkle:** a few small points near the lights fade in and out on slow, staggered cycles. Only the active beat's section sparkles, so at most 12 are animating at once (6 on mobile). Without JavaScript no sparkle runs.
- **Snow:** a CSS-only falling-snow layer, slow and heavy, in front of the hero image and behind text; fall time does not change along the arc.
- **prefers-reduced-motion:** snow stops or becomes a static speckle; entrance, reveal, light-up, breathing, sparkle, pulse, and drifting glows are removed; smooth scrolling is off; all content is visible immediately; bulbs and glows stay static and lit.
- **No JavaScript:** content, hero image, CSS menu, header, full-mix string lights (6 s cycle), snow and other CSS-only atmosphere remain. No section reveal, active link, beat changes, sparkle, enhanced focus moves or automatic menu closing.
- **Excluded:** pop-ups, modals, cursor effects, auto-playing audio, emoji, looping chase or blink patterns, animated filters, and any animation that starts without the visitor scrolling or loading the page.

### Build Notes

- **JavaScript does four jobs, nothing else:** (1) fade-up section reveal; (2) one IntersectionObserver that sets the active nav link and the body's `data-beat`; (3) move focus to a section heading after a nav, brand, or CTA click, after native fragment navigation has settled, with `preventScroll: true`; see state contract below; (4) menu: the script gives the checkbox `role="button"`, `aria-controls`, and a synced `aria-expanded`; Enter and Space toggle it, a link click closes the panel, Escape closes it and returns focus to the checkbox.
- **Stacking:** the prescribed decorative and text stacking contexts participate directly in the root stacking context; local child contexts (including column-anchored `z-index: 2` wash/bokeh siblings inside a non-stacking `.narrative-wrap`) are permitted within their assigned layer. Sections, `<main>`, `.narrative-wrap`, and the layers container must not set `z-index`, `transform`, `opacity` below 1, `filter`, `will-change`, or `isolation`. The z-index scale is in design-standard.md §5.
- **Overflow:** every section has `overflow: clip`; every fixed decorative layer has `overflow: hidden`. Neither creates a stacking context, and the sticky header stays outside both.
- **Ids:** `top`, `street`, `crowd`, `lights`, `arrival`, plus `main` and `menu-toggle`. `site-nav` is required on nav for aria-controls. Other unique IDs are allowed for SVG definitions and accessibility references, but no other fragment navigation targets.

## 4. Deterministic state and resilience contract (v3)

- Menu: initialize unchecked. The enhanced checkbox exposes computed name Menu (native label is sufficient if verified), role button, aria-controls=site-nav, aria-expanded matching checked. Preserve a usable labelled native checkbox without JS. Enter toggles once; Space uses native checkbox behavior or a prevented custom handler, never both. Escape only when narrow and open; return visible focus to toggle. Closed mobile links must not be focusable or exposed as visible navigation links. Desktop nav always visible, toggle hidden. On crossing to desktop reset checkbox and expanded state; if focus was on toggle move to brand; returning narrow stays closed and if focus was on a now-hidden link move to toggle. CSS-only fallback need not reset on resize. Do not trap focus. Open panel must not cover its own focus rings or be overpainted by bulbs: panel paints in front of decorative string, which remains visible outside it where possible; panel usability wins during open state.
- Focus: all five headings MUST have tabindex=-1; skip link targets focusable main. Preserve native fragment href and history, do not hijack scrolling. On ordinary same-page activation, make destination copy visible immediately (cancel pending reveal), close narrow menu and transfer focus to destination heading after native scroll settles. Use scrollend when available with bounded settling fallback (e.g. consecutive stable animation frames, maximum 2 seconds); immediate for reduced motion or no movement. Cancel stale requests on a newer navigation or user interruption; never focus a hidden element. Modified clicks are not intercepted. A zero-delay timeout alone is not a completion signal. Ensure destination focus is visible, not under sticky header; avoid extra scroll caused by focus. Header/menu changes and focus are the existing menu/focus jobs, not new JS jobs.
- Active beat: use one IntersectionObserver for active navigation (separate reveal observer permitted), rebuild its detection strip on viewport resize. Compute the same integer line y=round(0.4*viewport height) for observation and selection, clamped to [0,height-1]. A section owns the boundary when top <= y < bottom (next section at equality). Use a one-pixel strip and reconcile at boundary transitions, including slow up/down scroll; a passive scroll reconciliation if necessary belongs to this same job. Above first section choose Spark; below last choose Peak; in a transient interior gap retain last valid beat. Exactly one link aria-current=true when enhanced, no attribute on others. IDs map top→spark, street→glow, crowd→quicken, lights→lift, arrival→peak. No `street` beat value. Initial deep links, browser history and resize must update state.
- Reveals: observe the actual text block, not the full-height section; trigger once when any meaningful portion (at least 1 CSS px) enters usable viewport below header. Do not hide text until observer is successfully registered; do not hide already visible text on initialization. Focus/navigation forces immediate visibility. Never re-hide revealed content. If observer unavailable/fails, leave all text visible; other enhancement jobs still initialize. Isolate failures by job.
- Reduced motion: CSS rules must override every animation/transition including any pending reveal. On runtime change to reduce, clear pending hidden states and disconnect reveal observer; all copy remains visible. On restoring motion, previously exposed copy remains visible; no replay of entrance or switch-on in enhanced mode. The reveal job may set a document-level motion-preference state class to suppress one-off CSS animations after a preference change; never set individual decorative styles or manage decorative timers. All other CSS loops may resume. With JS disabled the CSS preference must still remove visible motion; a one-off CSS entrance may replay upon restoring motion if the browser restarts it.
- All decorative rendering, bulb creation, timing and animation are CSS/SVG only; no JS style writes, decorative DOM generation, animation timers or viewport-driven decorative manipulation. Local geometry variables in CSS are allowed. JS may change state classes and accessibility attributes only for its four jobs.
- Responsive layout: 640px governs type/spacing; 768px governs header and all mobile decorative counts/density. Test 639/640 and 767/768 boundaries. At zoom or unusually short height allow vertical scrolling and increased Hero height to preserve content. No horizontal document overflow at 320 CSS px. Use design-standard.md for exact visual rules.