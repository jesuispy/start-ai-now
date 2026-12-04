# PRD: Ottawa, 6:00 PM, On the Way to the Parade

## 1. Vision

A single-page static website that puts the visitor on an Ottawa sidewalk at 6:00 pm in December, walking through cold, muggy, messy snow toward the Christmas parade. The weather is real and muted; everything Christmas is lit, saturated, and alive inside it: bulbs, a tree, a glowing float, a brass band. The page opens on one striking illustrated image, then the excitement builds section by section until the parade lights take over. If a detail would suit any winter night, or any flat one, it doesn't belong.

Shared vocabulary across all documents:

- **Weather register:** Muted, soft, slow, heavy. Navy night, slush, fog, wet snow, breath.
- **Christmas register:** Saturated, glowing, lively. Red, green, gold, and ice-blue lights, a tree, a float, bokeh, sparkle.
- **Energy arc:** **Spark** (Hero) → **Glow** (Street) → **Quicken** (Crowd) → **Lift** (Lights) → **Peak** (Arrival).

## 2. User Personas

- **Al, 45, visitor to Ottawa (primary), on a laptop:** Remembers how a December evening in Ottawa felt. He judges whether the page sustains a single coherent mood without pop-ups, jarring effects, off-tone copy, or greeting-card kitsch.
- **Marie, 34, Ottawa resident, on a phone:** Reads on a cold walk or bus ride, one-handed, on a modest connection. She knows the slush, salt, and early dark, and needs fast loading, legible text, an immediate first image, and one-thumb mobile navigation.
- **Dev, 29, designer or developer, on a desktop:** Inspects craft across scroll, resize, keyboard navigation, and reduced-motion settings.

## 3. Feature List

### Must-Have

- **Sticky responsive header:** Wordmark (`Ottawa, 6 PM`), five direct section links (`Start`, `Street`, `Crowd`, `Lights`, `Parade`), a `Menu` toggle under 768 px, a skip link (`Skip to content`), and a hanging string of Christmas lights along the bottom edge.
- **Five-section scrolling narrative:** Hero (`#top`), Street (`#street`), Crowd (`#crowd`), Lights (`#lights`), and Arrival (`#arrival`) following the energy arc, with no footer.
- **Full-bleed Hero illustration:** One inline SVG of a snowy Ottawa street at dusk with a lit tree, lamp posts, overhead light swags, bokeh, a glowing float with sleigh at the vanishing point, and a crowd walking toward it.
- **Sensory copy:** Every section pairs weather details (slow, heavy verbs) with Christmas details (lively verbs), shortening sentences from unhurried at the start to quick at Arrival, stopping before the float arrives.
- **Two-register CSS atmosphere:** Fixed weather layers (sky gradient, haze/fog, 3-layer wet snow, subtle grain, vignette) paired with Christmas layers (beat-driven header bulbs, column-anchored bokeh, section/column colour washes, active-beat sparkles).
- **Peak at Arrival:** A 1 Hz drumbeat pulse in the light and three staggered radial parade glows drifting toward the viewer.
- **Reduced motion & no-JS resilience:** Full respect for `prefers-reduced-motion: reduce`, plus complete readability, CSS navigation, and 6 s full-mix lights when JavaScript is disabled.
- **Zero dependencies & fast payload:** Single self-contained `index.html` under 1,000,000 UTF-8 bytes, local system font stacks only, and zero external network requests.

### Deferred / Out of Scope

- Embedded web fonts, Open Graph tags, audio, backend services, forms (other than `#menu-toggle`), and footers.

## 4. Technical Constraints

- Single static `index.html` file with embedded CSS and vanilla JavaScript.
- JavaScript performs strictly four jobs (`site-contract.md` §3).
- No external network requests; local system fonts only; no raster images.
- Hero illustration is one inline SVG ≤ 60,000 UTF-8 bytes; small decorative inline SVGs (stars, grain) ≤ 2,000 UTF-8 bytes each, hidden from assistive technology.
- Total file size < 1,000,000 UTF-8 bytes.
- Looping animations animate `transform` and `opacity` only (never filters or blur).

## 5. Product & Quality Goals

- **Immediate occasion recognition:** The first screen clearly establishes a snowy December evening in Ottawa and an approaching Christmas parade, with the headline, subheadline, and `"Keep walking"` CTA completely readable inside the upper 55% open sky across mobile, desktop, and ultrawide viewports.
- **Progressive momentum:** Colour, light tempo, and copy rhythm build steadily from **Spark** to **Peak** while the wintry weather remains constant.
- **High legibility & accessibility:** Semantic landmarks, keyboard-operable menu and skip/section focus management, `prefers-reduced-motion` support, and WCAG AAA body contrast (≥ 7:1) over continuous composited atmospheric layers.
- **Lightweight performance:** Self-contained ~40 KB HTML payload with zero render-blocking external assets so first paint is immediate even on slower mobile connections.