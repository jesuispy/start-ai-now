# AGENTS.md — `start-ai-now` Repository Contract

## 1. Purpose & Ownership
This is a public AI engineering portfolio monorepo containing **modified, independently implemented builds and workflows**. Do not commit raw tutorial copies, verbatim paid course materials, or placeholder projects.

## 2. Repository Structure
- **Track-Based Layout:** Group projects under top-level learning tracks (starting with `agentic-engineering/`). Never place individual modules at the repository root (`scripts/` is reserved for repository tooling).
- **Just-In-Time Folders:** Never create empty placeholder directories for future tracks or modules. Create a folder only when committing finished work.
- **Self-Contained Projects:** Every application folder manages its own `package.json` or `pyproject.toml`, lockfile, `.env.example`, and local `README.md`. Never share root application dependencies.
- **Naming:** Prefix folders with a zero-padded two-digit module number followed by a descriptive project or workflow slug (`NN-<slug>/`, e.g., `01-spec-driven-site-workflow/`). Never commit verbatim course syllabus titles.

## 3. Two-Tier Rigor Standard
Apply rigor proportionate to the project's engineering signal:
- **Tier 1 (Workflow Runbooks & UI Builds):** Commit the working modified build or reproducible runbook, version-controlled agent configs (`CLAUDE.md`, `.claude/`, `.cursor/rules/`), and a concise `README.md` with Overview, Setup, Execution, and **My Modifications**.
- **Tier 2 (Core Systems, Data, & AI Builds — e.g., Full-Stack Backend, PostGIS, `pgvector` Semantic Memory, Audit Harnesses, Multi-Agent Systems):** Include everything in Tier 1 plus automated `tests/` or `evals/` with real recorded results (e.g., pass/fail counts, `recall@k`, p95 latency, or defect detection).

## 4. Anti-Hallucination & Evidence Rules
- **Never fabricate** missing original prompts, course comparisons, screenshots, benchmark numbers, or passing test results.
- **Run real checks:** Record actual commands, environment details, and outcomes. If a test cannot be executed locally, mark it `NOT RUN` or `BLOCKED` with the exact reason.
- **No silent weakening:** Never weaken assertions, skip failing tests without documenting them, or modify application behavior without owner approval.

## 5. Hygiene, Security & Git Discipline
- **Commit:** Shareable `CLAUDE.md`, `.claude/settings.json`, `.claude/commands/`, `.cursor/rules/`, custom specs, and prompts (after verifying no secrets or unsafe permissions).
- **Never Commit:** `.env` files, API keys, proprietary course assets, model weights (`*.safetensors`, `*.gguf`, `*.pt`), or datasets over 5 MB.
- **Commits:** Use atomic Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`, `eval:`).
- **Approval Gate:** Never run `git add`, `git commit`, or `git push` without explicit owner approval after reviewing the diff.

## 6. Zero-Argument `ship` Protocol (Auto-Discovery & Sitemap Sync)
When the user says `ship` (or `review and ship`)—with no folder path or module number provided—automatically execute these steps:

1. **Discover State & What's New:**
   - Run `git status --porcelain -uall` and `git diff --name-only HEAD` to find all untracked or modified project directories since the last commit.
   - Compare existing folders on disk against the index tables in `README.md` and `agentic-engineering/README.md` to detect unlinked or newly completed work.
   - Read each detected project's folder prefix (`01-`–`13-`) and `README.md` to infer its track, module row (`M1`–`M13`), and rigor tier (`Tier 1` or `Tier 2`). Ask a clarifying question only if the module mapping is genuinely ambiguous.
2. **Audit & Validate:**
   - Verify the project sits inside its proper track folder and uses the `NN-<slug>/` naming format (two-digit module prefix + descriptive project or workflow name).
   - Check the project's `README.md` for: Overview, Setup, Execution/Runbook, and **My Modifications** (3–4 evidence-backed bullets).
   - For **Tier 2** projects, confirm automated `tests/` or `evals/` exist, run them if the local environment supports it, and verify real results are recorded (or mark `NOT RUN` with exact commands).
3. **Hygiene Scan:**
   - Confirm no `.env` files, API keys, proprietary course assets, `node_modules/`, `.venv/`, model weights, or files > 5 MB are untracked or staged.
   - Confirm dependencies are isolated inside the project folder.
4. **Sync Sitemap & Progress Badges:**
   - **`agentic-engineering/README.md`:** Update each newly completed module row to `🟢 Complete`, add its relative folder link (`[`<folder>/`](./<folder>/)`) in the `Jump In` column, and recalculate the top `progress-X%2F12` badge from the total count of `🟢 Complete` rows.
   - **Root `README.md`:** If a new top-level track directory exists on disk, update its row in `Active Learning Tracks` from `🔜 Coming Soon` to `🟢 Active` with its relative link (`[`<track>/`](./<track>/)`).
5. **Handoff & Approval Gate:**
   - Output a concise **Audit Summary** (what was detected, pass/fail checks, any issues to fix) and the sitemap `git diff`.
   - Provide the exact `git add`, Conventional Commit, and `git push` commands—stopping before staging or pushing anything.

## 7. Automated State Snapshot Helper
- **Script:** `scripts/pack-review.sh` generates a timestamped Markdown evaluation packet inside `.reviews/` (ignored by Git).
- **Local Agent Trigger:** When asked to `plan` or `snapshot` next steps, run `./scripts/pack-review.sh --auto`, read the generated file in `.reviews/`, ask the user what they want to build or evaluate if the working tree is clean, and execute the 4-part Principal Systems Architect & Production Readiness Review.