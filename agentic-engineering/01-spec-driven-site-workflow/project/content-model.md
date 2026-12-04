# Content Model: Ottawa, 6:00 PM, On the Way to the Parade

Revision: v3. Read with CLAUDE.md and acceptance-tests.md; supersedes v2.

Scope: Must-Have features only. All copy lives in the HTML and reads without JavaScript. The hero illustration is the only content image; every other effect is CSS-only and has no content field.

Page order: Page Meta, Header, Hero, Street, Crowd, Lights, Arrival.

Shared vocabulary: **Weather register** (muted, slow, heavy) and **Christmas register** (lively, glowing, saturated). Energy arc: **Spark** (Hero), **Glow** (Street), **Quicken** (Crowd), **Lift** (Lights), **Peak** (Arrival). Copy gets shorter, faster, and warmer along it.

## Voice (narrative prose; labels, headings, metadata and image description follow their own fields)

- Second person, present tense, concrete and sensory.
- Pairing rule: every body pairs at least one weather detail with at least one Christmas detail. The weather gets slow, heavy verbs (slumps, drips, hangs); the Christmas detail gets the lively verb (blazes, spills, rings). In Arrival the weather detail is one word (for example "snow") in the first sentence.
- Weather detail bank: wet snow, slush, salt, early dark, damp cold, fog, breath, wet boots.
- Christmas detail bank: wreaths on doors, lit windows, strings of lights, a lit tree, red toques and mittens, hot chocolate steam, sleigh bells, a brass band, a drum, floats, children on shoulders, laughter. Carols are described, never quoted.
- Quiet at the start, quickening as it goes: sentences start long and unhurried and become short and fast by Arrival (see each section's rhythm).
- Show excitement, never announce it: steps quickening, a child's squeal, a drumbeat felt in the chest. Never use "excited", "amazing", "thrilled", or exclamation marks.
- Never: stock phrases ("magical", "winter wonderland", "jingle all the way"), greeting-card sentiment, brand names, or religious or commercial claims.
- No event facts, route directions, statistics, or calls to share or follow accounts. The required internal CTA and fictional time/place are exceptions.
- Plain paragraphs only; no lists, pull-quotes, forms, pop-ups, or modals.
- Word budget: the visible copy from Hero headline to Arrival closing line totals under 350 words. At the field maximums it is 330 (headline 8, subheadline 20, CTA 4, four headings 16, bodies 70 + 70 + 70 + 60, closing line 12). Navigation labels and alt text are not counted.

## Page Meta

- Title — max 60 characters; names the place, the moment, and the Christmas parade.
- Description — one sentence, max 155 characters.

## Header (navigation; not part of the walk)

- Skip link label — fixed text: "Skip to content".
- Brand — max 20 characters (e.g. "Ottawa, 6 PM"); links to the Hero.
- Nav labels — five links, one word each, max 8 characters, in this order: **Start** (Hero), **Street**, **Crowd**, **Lights**, **Parade** (Arrival).
- Menu label — fixed text: "Menu"; shown under 768 px only.

## Hero (Spark)

- Hero image alt text — one sentence, 15 to 25 words; describes the scene (snowy street at dusk, a lit tree, lamp posts, strings of lights, a crowd walking toward a glowing float); starts with the scene, not "image of".
- Headline — max 8 words; carries cold, Christmas, and momentum (a verb of movement).
- Subheadline — one sentence, max 20 words; adds 6:00 pm, Ottawa, December, and the Christmas parade without repeating the headline.
- Primary CTA — max 4 words, a verb of movement (e.g. "Follow the lights", "Keep walking"); goes to Street.

## Street (Glow)

- Heading — 1 to 4 words; names the setting.
- Body — 40 to 70 words; sentences of 14 to 20 words; the ground and the weather, paired with the first Christmas glow (a wreath, a lit window, lights strung over a doorway).

## Crowd (Quicken)

- Heading — 1 to 4 words.
- Body — 40 to 70 words; sentences of 10 to 14 words; people moving the same way and steps quickening are mandatory, as are breath, wool, red toques, mittens, hot chocolate steam and children on shoulders.

## Lights (Lift)

- Heading — 1 to 4 words.
- Body — 40 to 70 words; sentences of 8 to 12 words; fog and wet air turned to colour by strings of Christmas lights; the lift of excitement in the body.

## Arrival (Peak)

- Heading — 1 to 4 words.
- Body — 30 to 60 words; sentences of 4 to 8 words; reaches the edge of the parade; the weather barely noticed now (one weather word in the first sentence); a drum, a brass band, and sleigh bells described in words only, never quoted lyrics.
- Closing line — one sentence, max 12 words; the moment before the first float; ends on anticipation, not resolution.

## Binding decisions

- English only; generic unnamed parade; no real event facts. No footer or Open Graph fields. CTA stays. All listed length limits are mandatory. The image description describes the full illustration, not just a viewport crop.
- Street requires at least one of wreath, lit window, or lights above a doorway. Crowd requires all details listed above. Lights requires fog, wet air, Christmas strings and a physical indication of rising anticipation. Arrival requires drum, brass band and sleigh bells; the only explicit weather detail is the word snow in the first sentence. The float has not reached the visitor. Detail banks elsewhere are optional inspiration.
- Count whitespace-separated words after decoding HTML entities and stripping markup; hyphenated words and contractions count as one. Sentence boundaries are terminal punctuation (not the colon in 6:00); headings/labels are exempt from sentence rules. Count characters as Unicode code points including spaces. Visible narrative budget includes headings, CTA and closing line, excludes decorative/accessibility-only text and nav.

## Canonical copy (implementation baseline)

Use the exact text below (HTML escaping is allowed; compare decoded text with collapsed whitespace). Changes require updating this document and rerunning content and layout tests.

| Field | Exact text |
| --- | --- |
| title | Ottawa, 6 PM in December — On to the Christmas Parade |
| description | Walk through wet December snow in Ottawa at 6:00 pm as Christmas lights draw you toward the parade. |
| skipLinkLabel | Skip to content |
| brand | Ottawa, 6 PM |
| navLinks | Start; Street; Crowd; Lights; Parade |
| menuLabel | Menu |
| heroImageAlt | A snowy street at dusk with a lit Christmas tree, lamp posts, strings of lights and a crowd walking toward a glowing float. |
| headline | Follow Christmas lights through the wet snow |
| subheadline | At 6:00 pm in Ottawa this December, the first sounds of the Christmas parade reach you. |
| primaryCta | Keep walking |
| Street heading | The sidewalk |
| Street body | Wet snow slumps against the curb, and your boots sink into the slush beside the street. A wreath on a door catches your eye as amber light spills across the damp pavement. You pass another window where gold bulbs shine through the dark and warm the glass. |
| Crowd heading | Moving together |
| Crowd body | Your breath hangs low as wool brushes past your coat. Red toques bob ahead, and mittens swing between the passing shoulders. Hot chocolate steam rises as you fall into step with everyone. Children on shoulders lean forward, and your steps begin to quicken. |
| Lights heading | Light in the fog |
| Lights body | Fog hangs low, and Christmas lights spill colour through it. Red and green strings blaze across the wet air above you. Gold gathers on the pavement as your steps grow lighter. You lift your chin and move closer to the glow. |
| Arrival heading | At the corner |
| Arrival body | Snow settles as you reach the corner. A drum thuds in your chest. The brass band rings out ahead. Sleigh bells shake above the crowd. You rise onto your toes. Light spills across the road. |
| closingLine | You hold your breath as the glow draws nearer. |