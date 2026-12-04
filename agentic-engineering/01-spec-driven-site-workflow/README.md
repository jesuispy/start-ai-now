# Spec-Driven Static Website Workflow (Ottawa Lights)

## Overview

A contract-first workflow for building and auditing **Ottawa, 6:00 PM, On the Way to the Parade** as a single self-contained `index.html` using an AI coding agent.

The agent reads six governing specification files in `project/`, builds `sample-output/index.html` in strict section order, runs the executable acceptance test suite, fixes any defects, and writes a clear audit report to `sample-output/audit-log.md`.

**Build sequence:** Shell → Hero → Street → Crowd → Lights → Arrival. No footer.

## Folder Layout

| Path | Role |
| --- | --- |
| `README.md` | Usage runbook, four-prompt execution pipeline, and quick human preview checklist |
| `project/CLAUDE.md` | Agent operating contract, build order, and release status rules |
| `project/PRD.md` | Product vision, personas, feature scope, and quality goals |
| `project/content-model.md` | Canonical copy, word/character limits, and voice rules |
| `project/site-contract.md` | Page structure, section order, interactive behavior, and 4-job JS contract |
| `project/design-standard.md` | Colour tokens, typography, spacing, Hero projection math, atmosphere, and motion |
| `project/acceptance-tests.md` | Executable acceptance test suite run by the agent (`PASS` / `FAIL`) |
| `sample-output/index.html` | Completed self-contained reference website |
| `sample-output/audit-log.md` | Final audit report and test results |

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/jesuispy/start-ai-now.git
cd start-ai-now/agentic-engineering/01-spec-driven-site-workflow
```

Keep your working directory at the workflow root (`01-spec-driven-site-workflow/`) so the agent reads from `project/` and outputs to `sample-output/`.

### 2. Load the specifications into your AI environment

- **Local CLI or IDE agents (Claude Code, Gemini CLI, Cursor, Codex):** Launch the agent at the workflow root (`01-spec-driven-site-workflow/`) so it can read `project/*.md` and write `sample-output/index.html` and `sample-output/audit-log.md` directly.
- **Web Chat / Canvas environments (Web Gemini Canvas, Web ChatGPT Artifacts):** Upload all six files from `project/` into your chat or Project. Enable **Tools → Canvas** (or artifact preview) before Prompt 2 so you can preview the rendered website immediately.

## Execution

Run the four prompts below in order. All four prompts can run in the same session, or Prompts 3 and 4 can run in a fresh reviewer session with `project/*.md` and `sample-output/index.html` attached.

### 1. Preflight & Specification Summary

Confirm that the agent understands all six specifications before writing code.

```text
Read project/CLAUDE.md, project/PRD.md, project/content-model.md,
project/site-contract.md, project/design-standard.md and
project/acceptance-tests.md in full.

Do not write any code yet.

Provide a concise pre-build summary covering:

1. Core Vibe & Purpose: Summarize the project identity and
   intended atmosphere from PRD.md.
2. Exact Section Sequence: List the required page structure
   and sections in site-contract.md order.
3. Content: Confirm the canonical copy and content constraints.
4. Design & Engineering: Summarize the key design tokens,
   typography rules, Hero projection math and non-negotiable
   engineering constraints.
5. Specification Conflicts: Identify any contradictions or
   ambiguous rules across the six files.

End with "Ready to execute end-to-end build" if no blocking
conflicts exist.
```

### 2. End-to-End Section-by-Section Build & Self-Audit

Run this prompt once to execute the complete build and verification pass.

```text
Follow project/CLAUDE.md and execute the complete Ottawa Lights
website build using all six governing specification documents.

Execute the following three phases without stopping for
routine approval between sections.

Phase 1 — Incremental Construction

Build and verify one section at a time in this exact order:

1. Navigation and overall page structure (skip link, fixed
   atmosphere layers, sticky header, bulb string, main shell).
2. Hero (#top — Spark beat, inline SVG with responsive
   aspect-ratio framing bounds, upper-55% sky text/CTA).
3. Remaining content sections in exact site-contract.md order:
   Street (#street — Glow), Crowd (#crowd — Quicken),
   Lights (#lights — Lift, including column-anchored parade
   gradients), and Arrival (#arrival — Peak).
4. Confirm absence of footer (forbidden by site-contract.md
   and content-model.md).
5. Whole-site refinement and four-job vanilla JS integration.

After each section:

- Verify its purpose, content and behaviour against
  site-contract.md and content-model.md.
- Verify colours, typography, spacing, Hero projection math,
  atmosphere, texture and motion against design-standard.md.
- Run the applicable checks in acceptance-tests.md.
- Confirm that previously completed sections have not
  regressed.
- Correct confirmed defects before proceeding.

Phase 2 — Whole-Site Self-Audit & Correction

Review the complete HTML, CSS and JavaScript against all six
specifications and execute every check in acceptance-tests.md.

Correct any confirmed defect directly in index.html and repeat
affected checks to verify no regressions were introduced.

Do not modify specifications or weaken checks to make the
website pass.

Phase 3 — Delivery

Save or deliver the complete self-contained index.html (to
sample-output/index.html when working in the repository).

Provide a concise Build & Self-Audit Report containing:

- Sections completed in order.
- Defects identified and corrected.
- Acceptance test results (PASS / FAIL with concrete evidence).
- Final status according to CLAUDE.md.
```

### 3. Director's Audit & Expert Review

Review the completed website against all six specifications before final sign-off.

```text
You are conducting a professional code and visual review.
Your role is to find genuine problems, not to validate or
reassure.

Review sample-output/index.html against all six governing
specification documents in project/.

Disclose whether this is a self-review or a separate review.

Evaluate:

1. Structural integrity.
2. Content fidelity.
3. Design and code consistency.
4. Visual quality, Hero projection bounds and atmosphere.
5. Responsive behaviour, interaction and accessibility.

Verify SVG projection math across mobile, desktop, and
ultrawide aspect ratios, and verify worst-case composite
contrast analytically.

For every confirmed defect, report:

- Finding ID and Category.
- Exact location in the code.
- Governing specification and applicable acceptance test ID.
- Clear description and evidence of the problem.
- Specific suggested resolution.

Do not manufacture findings, duplicate root defects or
propose corrections that violate another requirement.

Follow the reviewer rules in CLAUDE.md.

Record all findings before making changes. Do not modify
the website during this review.
```

### 4. Corrections & Director's Audit Log

Resolve any findings from the review, repeat validation, and save the final audit log.

```text
Review the findings from the build self-audit and Director's
Audit against all six governing specifications in project/.

Resolve any confirmed defects in the following order:

1. Structural gaps.
2. Content and consistency violations.
3. Visual-quality issues.
4. Interaction and accessibility defects.

Fix one finding at a time, re-run the affected checks in
acceptance-tests.md, and confirm no regressions.

Perform final whole-site validation across every check in
acceptance-tests.md.

Save the final website to sample-output/index.html and
generate sample-output/audit-log.md using this structure:

# Director's Audit Log — Ottawa Lights

Date: [YYYY-MM-DD]
Auditor: [Builder / Reviewer Agent — disclose self-review or separate review]

## Structural Integrity
[Findings and resolutions — or Clean]

## Content and Consistency
[Findings and resolutions — or Clean]

## Visual Quality
[Findings and resolutions — or Clean]

## Interaction and Accessibility
[Findings and resolutions — or Clean]

## Reviewer Agent Additional Findings
[Additional findings and resolutions — or None]

## Validation Results
[Every acceptance-test ID from acceptance-tests.md with PASS / FAIL and evidence]

## Status
[Complete & Verified — or list any remaining FAIL items]

Confirm whether the complete website remains faithful to
the original project identity in PRD.md.
```

## Quick Human Preview Checklist (30-Second Visual Check)

Once `sample-output/index.html` is generated, open it directly in your browser (double-click the file—no server required) and glance through these five things:

1. **First Screen (Hero):** Confirm the snowy street, lit Christmas tree, glowing parade float, walking crowd, headline, subheadline, and "Keep walking" button all appear cleanly, with open dark sky behind the text.
2. **Header Bulbs:** Watch the header lights switch on from left to right and gently breathe, speeding up and shifting colour as you scroll from Start to Parade.
3. **Scroll & Atmosphere:** Scroll down through Street, Crowd, Lights, and Arrival—confirm the falling snow stays steady, the text is crisp and easy to read over the soft dark scrim, and the Arrival section pulses gently with approaching red, amber, and blue glows.
4. **Mobile Menu:** Narrow your browser window below 768 px and tap **Menu** to verify the dropdown opens cleanly over the lights and jumps to each section.
5. **Accessibility & Offline Check:** Confirm it works with Wi-Fi turned off and responds to your OS Reduce Motion setting.

## My Modifications

- **Six-Document Spec & Contract Architecture (`project/`):** Partitioned requirements across `CLAUDE.md`, `PRD.md`, `content-model.md`, `site-contract.md`, `design-standard.md`, and a 35-check `acceptance-tests.md` suite (`STR`, `CNT`, `CSS`, `LAY`, `HERO`, `BULB`, `MOT`, `NAV`, `A11Y`) with explicit conflict-resolution rules.
- **Custom Offline "Ottawa Lights" Single-File Build (`sample-output/index.html`):** Independently designed a 5-beat narrative (`Spark → Glow → Quicken → Lift → Peak`) in a self-contained `93,646`-byte HTML file with zero external requests, zero inline `style` attributes, a 19-token palette, a `33,536`-byte inline Hero SVG, CSS-only no-JS fallback, and `prefers-reduced-motion` non-replay protection.
- **Responsive Projection Math & WCAG AAA Contrast Bounds:** Enforced Hero-box aspect-ratio projection bounds (`--s`) across 17 tested viewports (`320×568` to `3440×1440`) to keep the upper 55% sky clear, alongside feathered `--night-deep` scrims verified at `≥ 9.26:1` rendered contrast.
- **Four-Prompt Build & Adversarial Audit Loop (`sample-output/audit-log.md`):** Formalized Preflight → Incremental Build → Director's Audit → Corrections with transparent self-review disclosure; the audit caught and resolved three defects (`F-01` missing red/green road reflections, `F-02` ultrawide crowd edge cropping, and `F-03` mobile Arrival halo text overlap) to reach `35/35 PASS`.
