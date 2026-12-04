# Design Standard: Ottawa, 6:00 PM, On the Way to the Parade

**The feeling:** a cold, damp December evening, an hour after dark, in muggy, messy snow, and every Christmas thing in it is alive. The weather mutes; Christmas shines through it. The page starts cold and gets warmer, brighter, and louder as you walk, and by Arrival the parade lights have taken over, still seen through wet air, never harsh.

Use this document for every visual decision. If a choice isn't covered, ask which register it belongs to: **Weather** things (night, slush, fog, snow, breath, grain, vignette) are muted, soft, slow, and heavy. **Christmas** things (bulbs, strings, tree, float, bokeh, washes, sparkle, the header, the headline glow) are saturated, glowing, and lively. Allowed Christmas motifs are bulbs, light strings, a small four-point star, the tree and float inside the hero image, and bokeh; no emoji, clip-art, Santa or candy-cane icons, or greeting-card ornaments.

Shared vocabulary: **Spark** (Hero), **Glow** (Street), **Quicken** (Crowd), **Lift** (Lights), **Peak** (Arrival). §6 gives the values.

## 1. Colour Palette

Define exactly these custom properties on `:root`. All authored colours derive from palette tokens, except the two explicit atmospheric RGB exceptions in §5 and neutral SVG turbulence noise. `transparent`, `currentColor` (resolved to approved colours), opacity and token-derived colour-mix are allowed. No other literal colours outside the root block. Local non-root geometry, timing and component variables are allowed.

```css
:root {
  /* Weather register */
  --night-deep: #0A101A;
  --night: #0E1624;
  --night-mid: #1A2536;
  --slush: #3A4250;
  --slush-light: #5B6575;
  /* Text */
  --text: #E6E2DA;
  --text-soft: #AEB4BE;
  /* Christmas register */
  --amber: #E8A33D;
  --amber-bright: #F2B65A;
  --bulb: #FFD9A0;
  --gold: #F6C453;
  --red: #E0313F;
  --green: #2FA36B;
  --blue: #5AA9FF;
  --cranberry: #8E1B3A;
  --evergreen: #14583A;
  /* Layout and motion */
  --space: 8px;
  --nav-h: 64px;
  --ease: cubic-bezier(0.22, 0.61, 0.36, 1);
}
```

| Token | Use |
| --- | --- |
| `--night-deep`, `--night`, `--night-mid` | Sky gradient (top to bottom), base background, vignette edges, text scrim, hero silhouettes |
| `--slush`, `--slush-light` | Ground tones, distant snow, hazy greys |
| `--text` | Headings, body text, nav links (14:1 on `--night`, 6.5:1 on `--evergreen`) |
| `--text-soft` | Subheadline only (8.7:1 on `--night`) |
| `--amber` | Streetlight and window glows; CTA hover |
| `--amber-bright` | Focus outlines only |
| `--bulb` | Warm-white core of every bulb; the closing line |
| `--gold` | Header wordmark, active nav link, h1 glow, star, gold bulbs (5.2:1 on `--evergreen`) |
| `--red`, `--green`, `--blue` | Bulbs, glows, toques and scarves in the hero image; never as text or large solid fills |
| `--cranberry` | Crowd section wash; horizon in the hero image |
| `--evergreen` | Header bar and menu panel; Lights section wash |

Rules:

- Pure white (`#FFFFFF`) and pure black (`#000000`) are forbidden.
- The Christmas register may use full-strength colour only in bulb cores (8 px), sparkle points (3–4 px), small hero-image details, the header bar, the CTA on hover and focus, and the gold accents above. Elsewhere it appears as soft gradient glows and washes within the caps in §5.
- Contrast: body text (`--text`, relative luminance $L \approx 0.763$) is at least 7:1 (WCAG AAA) and the closing line (`--bulb`, $L \approx 0.734$) at least 4.5:1 against their worst-case background after the text scrim (§5). Worst-case composited luminance across continuous background layers under narrative text must be **≤ 0.066** (guaranteeing ≥ 7:1 with `--text` and ≥ 6.6:1 with `--bulb`); verify by computing the sRGB composite of the active layers. Transient sub-5 px particles (drifting snow flakes ≤ 5 px, off-column sparkles, and 4% static micro-grain) are excluded from the static background composite bound. Nav text, subheadline, and CTA (including hover/focus) are at least 4.5:1, and `--amber-bright` focus outlines are at least 3:1 against adjacent colours.

## 2. Typography

No external requests; use these local stacks.

- **Headings and wordmark:** `Georgia, "Iowan Old Style", "Times New Roman", serif`
- **Body and UI:** `"Avenir Next", "Segoe UI", system-ui, -apple-system, sans-serif`

| Element | Size | Weight | Line height | Letter spacing | Colour |
| --- | --- | --- | --- | --- | --- |
| Wordmark | `1.125rem` | 400 | 1 | 0.01em | `--gold` |
| Nav links, Menu button | `1rem` | 500 | 1 | 0.04em | `--text` |
| h1 (Hero headline) | `clamp(2rem, 6vw, 3.5rem)` | 400 | 1.1 | -0.01em | `--text` |
| h2 (section headings) | `clamp(1.5rem, 3.5vw, 2.25rem)` | 400 | 1.2 | 0 | `--text` |
| Subheadline | `1.125rem` mobile, `1.5rem` from 640 px | 400 | 1.5 | 0.005em | `--text-soft` |
| Body | `1.125rem` (18 px) mobile, `1.25rem` (20 px) from 640 px | 400 | 1.65 | 0.005em | `--text` |
| Closing line | `clamp(1.375rem, 4vw, 1.75rem)` | 400, italic | 1.4 | 0.005em | `--bulb` |
| CTA | `1rem` | 500 | 1 | 0.04em | `--text` |

Rules:

- The h1 carries a gold glow: `text-shadow: 0 0 28px color-mix(in srgb, var(--gold) 45%, transparent)`. No other text glows except the CTA on hover and focus.
- A four-point star (12 px, `--gold`, `aria-hidden` inline SVG, 2,000 UTF-8 bytes or less) sits before the wordmark and above each h2, 8 px from the text.
- No bold in body copy, no all caps, no festive typefaces.
- Underlines appear only on CTA hover/focus (1 px amber), active nav (2 px gold), and Menu hover/focus (1 px gold) or open (2 px gold).
- The CTA is a pill: 1 px border in `--gold` at 60% opacity, radius 999px, no fill; on hover and focus the border moves to `--amber`.
- Measure: narrative column max width `60ch`, text left-aligned, column anchored to the section left padding edge (24 px under 640 px, 32 px otherwise); no auto horizontal centring of narrative columns. Hero alone is horizontally centred, with text block at most `48rem` wide.
- Text rendering: `-webkit-font-smoothing: antialiased`; `text-wrap: balance` on headings.

## 3. Spacing

Base unit: **8 px** (`--space`). Scale: 4, 8, 16, 24, 32, 48, 64, 96, 128 px. All layout spacing uses the scale; derive repeated spacing values from `--space` (including half-unit for 4 px) and header offsets from `--nav-h`. Effect sizes, viewport-relative hero geometry, border widths, focus outlines and explicitly specified touch minimums are exceptions.

Content spacing:

| Use | Under 640 px | From 640 px |
| --- | --- | --- |
| Page side padding | 24 px | 32 px |
| Section vertical padding | 96 px | 128 px |
| Section minimum height | `calc(100svh - 64px)` | `calc(100svh - 64px)` |
| Hero minimum height | `max(calc(100svh - 64px), 720px)` | `max(calc(100svh - 64px), 720px)` |
| Section `scroll-margin-top` | 64 px | 64 px |
| Hero top padding (text starts in the sky) | `8svh` | `8svh` |
| Heading to body gap | 24 px | 32 px |
| Paragraph gap | 24 px | 24 px |
| Hero stack gap: headline to subheadline | 24 px | 32 px |
| Hero stack gap: subheadline to CTA text (the CTA box starts 32 px down; its 16 px padding adds the rest) | 48 px | 48 px |
| CTA padding | 16 px 24 px (minimum height 44 px) | same |
| Section reveal offset | 16 px | 16 px |

Header spacing (keyed to the 768 px breakpoint, not 640 px):

| Use | Under 768 px | From 768 px |
| --- | --- | --- |
| Header height (`--nav-h`) | 64 px | 64 px |
| Header side padding | follows page side padding | follows page side padding |
| Nav link gap | n/a (stacked in the panel) | 32 px |
| Menu panel row height | 48 px | n/a |
| Menu button | at least 44 px tall | hidden |
| Bulb spacing along the header | 64 px | 32 px |

Philosophy: generous and unhurried at the start, with room for the cold air; the page quickens through shorter copy and livelier light, not tighter gaps. Sections are separated by space and colour only, with no rules, boxes, or cards.

## 4. Hero Image & Responsive Projection Bounds

An illustration, one inline SVG, 60,000 UTF-8 bytes or less, `viewBox="0 0 1600 900"`, `preserveAspectRatio="xMidYMax slice"`, `role="img"` with `aria-label` from the content model. It fills the Hero edge to edge below the header and scrolls with the page. Use one inline SVG with responsive CSS-only internal group transforms; the outer viewBox and preserveAspectRatio remain as specified. No extra content SVG or JS art changes.

**Protected sky & Hero-box projection contract:**

- The upper 55% of the rendered Hero is open sky with no bokeh, skyline, clock tower, tree star, lamp halos, or overhead swags. The headline, subheadline, and CTA sit entirely within it: the CTA bottom edge is at or above 55% of rendered Hero height at baseline viewport sizes.
- Because the 64 px sticky header sits in normal flow above the Hero, the rendered Hero box has width $W_{\text{hero}} = W$, height $H_{\text{hero}} = \max(H - 64, 720)$, and aspect ratio $R_{\text{hero}} = W_{\text{hero}} / H_{\text{hero}}$ (up to $1.089 \times$ wider than the viewport ratio $R_{\text{vp}} = W/H$, peaking at $H = 784\text{ px}$). All slice/crop projection bounds MUST be evaluated against **$R_{\text{hero}}$**, not $R_{\text{vp}}$.
- In master `1600×900` coordinates, the vanishing point sits at `(800, 612)` (68% down) and the highest foreground element or halo top sits at $y_m \ge 505$ (strictly below the $y = 495$ 55% line for all $R_{\text{hero}} \le 16/9 \approx 1.7778$).
- For wider Hero boxes ($R_{\text{hero}} > 1.7778$), `preserveAspectRatio="xMidYMax slice"` maps the rendered 55% sky boundary to $y_{55} = 900 - 720 / R_{\text{hero}}$. Scaling `.hero-scene` around `(800, 900)` by $s$ maps $y_m = 505$ to $y_{\text{scaled}} = 900 - 395s$, requiring:
  $$s \le \frac{720}{395 \, R_{\text{hero}}} \approx \frac{1.8228}{R_{\text{hero}}}$$
- Use continuous CSS trigonometric scaling on `.hero-scene` (with Hero-box-compensated `@supports` fallback queries) so $s$ tracks $R_{\text{hero}}$ exactly at every width and height:
  ```css
  .hero-scene {
    --hero-h: max(calc(100svh - var(--nav-h)), 720px);
    --s-fit: tan(atan2(calc(1.822 * var(--hero-h)), 100vw));
    transform-origin: 800px 900px;
    transform: scale(clamp(0.55, var(--s-fit), 1));
  }
  ```
  (Fallback where `tan(atan2(...))` is unsupported: `@media (min-aspect-ratio: 13/8)` applies `scale(0.88)` and `@media (min-aspect-ratio: 15/8)` applies `scale(0.60)`.)
- On portrait aspect ratios (`max-aspect-ratio: 11/10` and `max-aspect-ratio: 2/3`), outer tree, lamp, swag, and crowd groups converge horizontally toward $x = 800$ so every required subject remains inside the rendered frame even when the `720 px` minimum height applies.

Composition, back to front, one-point perspective with the vanishing point at 50% across and 68% down:

1. **Sky:** gradient `--night-deep` at the top, `--night-mid` at 45%, `--cranberry` at 62%, `--amber` at 68% (the horizon glow).
2. **Parade glow:** a radial glow at the vanishing point; amber core, red edge, with green and blue haze, at 70% opacity at the core fading to 0. It is the only animated part of the image (opacity breathing, 8 s).
3. **Skyline:** low rooftops in `--night-deep` with about 20 small lit windows in `--amber`, plus one stone clock-tower silhouette to hint at Ottawa, kept generic and unlabelled.
4. **Street:** wet pavement in `--slush` from the horizon (68%) down, with vertical colour streaks (red, green, gold, amber) under each light at 45% opacity as reflections.
5. **Float:** a lit parade float silhouette at the vanishing point, outlined with `--gold`, `--red`, and `--green` bulbs, with a small sleigh shape on top.
6. **Tree:** a tall Christmas tree silhouette in the left third, outlined with multicolour bulbs and a gold star on top.
7. **Lamp posts:** five per side, receding, each with a `--bulb` core, an amber halo scaled by distance, and a red-and-green bulb garland.
8. **Strings of lights:** three swags crossing the street overhead, receding, in saturated bulb colours with halos, all below the protected sky boundary.
9. **Bokeh:** 24 circles, 6 to 40 px radius, in `--red`, `--green`, `--gold`, and `--blue` at 25 to 55% opacity (radial-gradient fills, not blur filters), in the lower 45% only.
10. **Crowd:** 12 to 18 silhouettes in `--night-deep` seen from behind, walking toward the glow, larger at the edges and cropped by the frame, with a gold rim on the side facing the glow, two or three `--red` toques, one `--green` scarf, and one child on shoulders.

Rules:

- At most three filters in the Hero SVG (Gaussian blur only); no animated filters; animate opacity only. The separate static grain turbulence and static near-snow blur are explicit exceptions to Hero filter rules.
- Palette tokens only; no photographic textures; weather softness (blur, haze) increases with distance, Christmas colour stays saturated.

## 5. Texture and Atmosphere

Layers, back to front, with explicit z-indexes. All decorative layers are `pointer-events: none`; fixed layers are `position: fixed` with `overflow: hidden`, section layers are `position: absolute` inside their section or non-stacking column wrapper.

| z-index | Layer | Position | Register |
| --- | --- | --- | --- |
| 0 | Sky gradient: `--night-deep` 0%, `--night` 50%, `--night-mid` 100% | fixed | Weather |
| 1 | Hero image (§4) | absolute, Hero only | Both |
| 2 | Section washes (`.wash`) and column-anchored washes/bokeh (`.column-wash`, `.column-bokeh`) (§6) | absolute, per section / column | Christmas |
| 3 | Haze (approved literal exception): `rgba(120, 140, 160, 0.06)` thickening to `0.10` at the bottom; fog blobs in `--night-mid` at 40% | fixed | Weather |
| 4 | Snow (below) | fixed | Weather |
| 5 | Grain: static SVG `feTurbulence` data URI at 4% opacity, normal blend, 2,000 UTF-8 bytes or less | fixed | Weather |
| 6 | Vignette (approved literal exception): transparent centre to `rgba(6, 9, 15, 0.40)` at the edges | fixed | Weather |
| 7 | Text blocks and the CTA, with a scrim for narrative blocks only | relative | n/a |
| 100 | Header, menu panel, and the header's bulb string | sticky | Christmas |

Text scrim: every body text block (Street to Arrival) carries a `::before` pseudo-element, `inset: -64px -48px`, `z-index: -1` inside the block, filled with `--night-deep` at 55% and feathered by a mask so the edges fade over 48 px outside the text (`mask-image` of two linear gradients, `mask-composite: intersect`, with the `-webkit-` equivalents). The scrim is therefore a flat 55% across the whole text area and soft-edged, never a visible box. The Hero text sits on open sky and needs no scrim.

Section bokeh: each section from Street to Arrival carries 8 soft bokeh discs (4 on mobile) in `.column-bokeh` (`z-index: 2` inside `.narrative-wrap`), 70 to 190 px (90 to 240 px in Arrival), positioned relative to the actual text column, with disc centres in its outer left/right quarters or just outside its edges (never central half), filled with a radial gradient of the beat's colours at 30% at the centre and 18% at 65% radius.

Snow: three depth layers, CSS only, in front of the hero image and washes.

- Far: 2 px flakes, `--slush-light`, 35% opacity, fall time 28 s.
- Mid: 3 px flakes, `--text`, 60% opacity, fall time 20 s.
- Near: 5 px flakes, `--text`, 90% opacity, 1 px blur, fall time 14 s.
- Horizontal drift of up to 30 px per layer. Snow falls heavy and wet at constant per-layer speed along the whole arc. CSS loops must join seamlessly (`0%` and `100%` share identical horizontal offset and exact tile vertical period). Under 768 px use far and mid only, each at half desktop density per equal area (±10% tolerance for clipping). Static 1 px near-flake blur is allowed; never animate filter.

Header bulb string: a 1 px `--gold` wire along the header's bottom edge with bulbs hanging 16 px below it, every 32 px from 768 px and every 64 px below; each bulb has an 8 px `--bulb` core and a 20 px diameter radial-gradient halo at maximum 45% centre opacity in its colour, built from CSS gradients or an inline SVG data URI of 2,000 UTF-8 bytes or less. Colours and tempo follow the beat (§6); with no beat set (no JavaScript) the string shows the full mix on a 6 s cycle. Full mix is red, green, blue, gold, amber in repeating order. Fixed centre-to-centre spacing, never space-around. Cover full supported viewport width (320–3440 CSS px). Use CSS-only static bulbs with responsive `--vis-count` width bands supporting per-bulb switch-on and four phases; no JS bulb creation or inline animation writes. Core and halo are separate paint layers; only halo breathes. At open mobile menu, panel paints above decorative bulbs so no row or focus indicator is obstructed.

Washes and glows caps (verified against the scrim): cranberry wash 30%, evergreen wash 40%, gold wash 22%, parade glows 30%, bokeh 30%, bulb halos 45% (small, away from text). Glows and washes are radial or linear gradients, never `filter` blurs. Caps apply to individual gradient peaks; gold base washes max 22%, parade glow components max 30% except any gold component also max 22%. Hero illustration glow values in §4 are explicit exceptions to section caps.

Rules:

- Depth comes from layering and softness: farther means cooler and dimmer; nearer means brighter and larger.
- Sections, `<main>`, `.narrative-wrap`, and the layers container never create stacking contexts (no `z-index`, `transform`, `opacity` below 1, `filter`, `will-change`, or `isolation`); the prescribed layer and text stacking contexts participate directly in the root stacking context; local pseudo-elements/children (scrim, glow, menu) may stack within their owning layer. Sections use `overflow: clip`.
- No drop shadows on boxes, no glass or backdrop blur, no hard edges, no sharp-focus photography.
- Total page weight under 1,000,000 UTF-8 bytes; prefer gradients and CSS over images.

## 6. Energy Arc

The page gets warmer, more colourful, and faster along the walk. The body's `data-beat` attribute selects the header's string-light row and starts the active section's sparkle; each section carries its own wash.

| Beat | Section | Header bulb colours | Bulb breathing cycle | Section & column wash | Extras |
| --- | --- | --- | --- | --- | --- |
| Spark | Hero | `--gold` and `--amber`; switch on once over 1.6 s | 9 s | Hero image horizon glow | Float glow breathes over 8 s |
| Glow | Street | repeating gold, amber, red | 8 s | `--night-mid` base with three amber window glows at 28% on `.wash` | 8 bokeh (`--amber`, `--gold`); 6 sparkles |
| Quicken | Crowd | `--red`, `--gold`, `--green` alternating | 6 s | `--cranberry` at 30%, rising from the bottom on `.wash` | 8 bokeh (`--red`, `--gold`, `--green`); 8 sparkles |
| Lift | Lights | `--red`, `--green`, `--blue`, `--gold` alternating | 4 s | `--evergreen` at 40% rising from the bottom on `.wash`, plus two overlapping parade gradients on `.column-wash` (`z-index: 2` inside `.narrative-wrap`, sized to the actual text column): `--gold` at 22% and `--red` at 18%, fading to transparent, centred near the lower half of the text block | 8 bokeh (`--red`, `--green`, `--blue`, `--gold`); 10 sparkles |
| Peak | Arrival | red, green, blue, gold, amber repeating | 3 s | `--gold` at 22% radial on `.wash`, plus red, blue, and green halos at 30% positioned outside the left-anchored text column so continuous luminance under text stays ≤ 0.066 | 8 large bokeh (full mix); 12 sparkles; 1 Hz pulse; three approaching glows; closing line in `--bulb` |

Peak details:

- **Pulse:** the gold radial wash and red/blue/green halos share one pulse group moving between 88% and 100% opacity in one complete second; approaching discs and bokeh are separate, `ease-in-out`, like a drumbeat felt through the ground. Amplitude stays at 12%, and the rate never exceeds 1 Hz.
- **Approaching glows:** three soft radial-gradient discs (no filter blur) (`--red`, `--amber`, `--blue`), 160 to 240 px, originate with disc centres at 45%, 50%, 55% of section width near its top, and drift toward the viewer, scaling 0.5 to 1.2 over 14 s while their opacity rises to 25% and falls to 0; staggered by 4.5 s; transform and opacity only.
- **Sparkle:** 3 to 4 px `--bulb` points placed outside the narrative text column near light sources; each fades 0 to 100% to 0 over 2.4 s or longer, staggered. Only the active beat's section animates its sparkles, so at most 12 run at once (6 on mobile, where counts are halved). Without JavaScript no sparkle runs.

## 7. Interactions and Motion

The movement should feel muffled and damp, like sound through snow, with a heartbeat growing underneath: soft landings, nothing snapping, tempo rising along the arc.

**Easing and timing**

- Standard easing: `var(--ease)` (`cubic-bezier(0.22, 0.61, 0.36, 1)`). Use it for entrances, reveals, menu and hover/focus. Snow uses linear vertical motion; breathing and pulse use ease-in-out; sparkle and approaching glows use standard easing. No bounce or spring.
- Durations: hover and focus 200 ms; menu panel open and close 200 ms; section reveal 600 ms; Hero entrance 1200 ms; lights switch-on 1.6 s; bulb breathing, glows, and sparkle per §6.

**Elements**

- **Hero image:** painted at load with no fade.
- **Hero entrance:** headline, subheadline, and CTA fade in (opacity 0 to 1) over 1200 ms, staggered by 200 ms.
- **Lights switch-on:** CSS-only, once at initial stylesheet application (time zero). First visible bulb starts at 400 ms; last visible bulb finishes at 2000 ms (1.6 s total sequence). Use 350 ms fade and distribute starts across 1250 ms based on visible bulb count via fine-grained `@media` `--vis-count` bands so timing stays within ±100 ms across all baseline widths. Offscreen bulbs must not determine visible sequence duration. No restart of already visible bulbs on beat change or resize; newly exposed bulbs must be lit without replaying the visible sequence. No inline JS animation. Breathing follows switch-on via CSS initial delay.
- **Section reveal:** heading and body fade up (opacity 0 to 1, translate-Y 16 px to 0), once per section, 600 ms.
- **Bulb breathing:** bulbs breathe in four phase groups (`nth-child(4n+1)` to `nth-child(4n+4)`), each offset by a quarter of the current beat's full cycle (0, −T/4, −T/2, −3T/4); halo alone moves 85% → 100% → 85% over T with ease-in-out; core stays constant after switch-on. Use full-cycle keyframes or mathematically equivalent timing. No chase or pattern is visible.
- **Nav links and brand:** colour moves from `--text` to `--gold` on hover and focus; focus adds a 2 px `--amber-bright` outline with 4 px offset.
- **Menu panel:** opens with opacity 0 to 1 and translate-Y -8 px to 0 over 200 ms; backed by `--evergreen`, with a 2 px `--gold` bottom border.
- **CTA hover and focus:** it warms like a lit window. Text moves from `--text` to `--amber`; `text-shadow: 0 0 16px color-mix(in srgb, var(--amber) 45%, transparent)`; a 1 px amber underline appears with 6 px offset. No scale, no movement; the CTA's border also moves to `--amber`.
- **Press (touch):** opacity 0.8 while pressed, for links, the Menu button, and the CTA.
- **Text and decorative layers:** no hover states.

**Reduced motion** (`prefers-reduced-motion: reduce`)

- Snow becomes a static speckle; entrance, reveal, switch-on, breathing, sparkle animation, pulse and approaching motion are disabled; smooth scrolling is off; text visible immediately. Bulbs and existing glow groups hold at 92% of normal maximum opacity, applied once (not compounded on parent and child). Approaching discs remain static at 23% opacity (92% of 25%); sparkles may be hidden. Hover/focus colours and underlines remain with no transitions. Preference changes must work during a session; no replay of entrance/switch-on when motion returns in enhanced mode. See site-contract.md §4 for the no-JS exception and permitted preference state class.

**Forbidden:** parallax, cursor effects, scroll-jacking, auto-playing audio, flashing, strobing, or looping chase or blink light patterns, animated filters, backdrop blur, blend modes, emoji, and anything that animates without a page load or scroll to cause it.