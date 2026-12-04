# Ottawa Lights — Agent Operating Contract

This file applies to every implementation and review agent. Read all six specification files in full before writing code.

## Mission and Scope

Build one static, immersive Christmas walk on an Ottawa sidewalk at 6:00 pm in December. The weather register is muted, wet, and heavy; the Christmas register is saturated, alive, and progressively warmer. The story ends just before the first parade float arrives, progressing through **Spark → Glow → Quicken → Lift → Peak**.

Deliver one self-contained `index.html` (embedded CSS, vanilla JS, and one inline content SVG). Do not add a footer, frameworks, build tools, backend code, analytics, external network requests, raster images, or extra site files. Offline use is mandatory. JavaScript is strictly limited to the four responsibilities defined in `site-contract.md`.

## Document Authority

- `PRD.md` — Product vision, user personas, scope, and product goals.
- `content-model.md` — Exact canonical copy, word/character limits, and voice rules.
- `site-contract.md` — Page structure, section order, interactive behavior, and JS scope.
- `design-standard.md` — Colour tokens, typography, spacing, Hero-box projection math, atmosphere, and motion.
- `acceptance-tests.md` — The executable test suite the agent runs to verify the build.
- `CLAUDE.md` — Build workflow, conflict handling, and review standards.

All `MUST` / required rules are mandatory. Specific documented exceptions take precedence over general rules within their domain. Never silently choose between conflicting rules; record any conflict and resolve it at the source before building.

## Build Procedure (Do Not Stop Between Sections)

1. **Preflight:** Read all six specification files in full. Verify Hero-box SVG projection math and composite color contrast bounds before writing code.
2. **Content:** Use the canonical copy in `content-model.md` verbatim. Do not alter or add visible text.
3. **Incremental Construction:** Build and verify in strict order:
   - Page shell (skip link, fixed atmosphere layers, sticky header, bulb string, main container)
   - Hero (`#top` — Spark)
   - Street (`#street` — Glow)
   - Crowd (`#crowd` — Quicken)
   - Lights (`#lights` — Lift)
   - Arrival (`#arrival` — Peak)
   - Confirm there is no `<footer>`
   - Four-job vanilla JavaScript enhancement
4. **Whole-Site Audit & Correction:** Run every check in `acceptance-tests.md` against the completed `index.html`. Fix any confirmed defect immediately and re-run affected checks to confirm no regressions were introduced. Keep HTML, CSS, and JS clean, readable, and unminified, with zero inline `style` attributes and zero JS style writes.
5. **Adversarial Review:** Review the completed `index.html` against all six specifications as an independent auditor (disclosing self-review if performed by the builder). Fix and retest any confirmed issue.
6. **Delivery:** Output the final `index.html` and a clear, concise summary of sections built, defects fixed, and test results.

## Verification & Release Status

Every test in `acceptance-tests.md` is designed to be executable and verifiable by the agent during the build and audit process:

- **PASS:** The requirement is verified with concrete evidence from the code, geometry calculations, or luminance checks.
- **FAIL:** The code violates the requirement and must be fixed before delivery.

Do not invent test runs or claim to have operated external browsers, physical phones, or human focus groups. When all checks in `acceptance-tests.md` pass with zero open defects, the deliverable status is **Complete & Verified** (ready for human browser preview).

## Reviewer Rules

For any defect found during review, report:

1. Finding ID and Category (Structural, Content, Consistency, Visual/CSS, Accessibility/JS)
2. Exact location in `index.html`
3. Governing specification rule and acceptance test ID
4. Clear explanation and evidence of the defect
5. Specific fix and regression checks

Do not manufacture findings, duplicate root causes, or propose fixes that break another requirement. Always disclose whether the review is a self-review or a separate review.