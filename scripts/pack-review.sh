#!/usr/bin/env bash
set -euo pipefail

SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--self-test" ]]; then
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  cd "$TMP_DIR"
  git init -q
  git config user.email "test@example.com"
  git config user.name "Test"
  printf ".reviews/\n" > .gitignore
  printf "# Root\n" > README.md && printf "# AGENTS\n" > AGENTS.md
  mkdir -p agentic-engineering
  printf "# Track\n" > agentic-engineering/README.md
  cp "$SCRIPT_PATH" ./pack-review.sh
  chmod +x ./pack-review.sh
  printf "# Old\n" > agentic-engineering/old-claude.md
  git add .
  git commit -qm "init"

  # Simulate modified .gitignore, spaced project path, hidden .claude/, and renamed CLAUDE.md
  printf "# extra\n" >> .gitignore
  mkdir -p "agentic-engineering/my proj/.claude"
  printf "# Spaced Project\n\n## My Modifications\n- Space test\n" > "agentic-engineering/my proj/README.md"
  printf "{}\n" > "agentic-engineering/my proj/.claude/settings.json"
  git mv agentic-engineering/old-claude.md "agentic-engineering/my proj/CLAUDE.md"

  ./pack-review.sh --auto >/dev/null
  PACKET="$(ls -t .reviews/review-packet-*.md | head -n 1)"

  grep -q '\./\.gitignore' "$PACKET"
  grep -q 'my proj/\.claude/settings\.json' "$PACKET"
  grep -q 'Space test' "$PACKET"
  grep -q 'my proj/CLAUDE\.md' "$PACKET"
  echo "✅ Self-test passed: .gitignore, hidden .claude/, spaces in paths, and renames verified."
  exit 0
fi

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

AUTO_MODE=false
if [[ "${1:-}" == "--auto" ]]; then
  AUTO_MODE=true
fi

TIMESTAMP="$(date '+%Y-%m-%d_%H%M%S')"
HUMAN_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"
OUT_DIR=".reviews"
mkdir -p "$OUT_DIR"
OUT_FILE="$OUT_DIR/review-packet-${TIMESTAMP}.md"

if [[ "$AUTO_MODE" == false ]]; then
  echo "What do you want to plan, build, or review? (Press Enter to auto-detect from git status):"
  read -r USER_INTENT || true
  if [[ -z "${USER_INTENT:-}" ]]; then
    USER_INTENT="Auto-detect untracked or modified folders from the Git state below. If the working tree is clean, ask me what module, track, or project I want to plan next."
  fi
else
  USER_INTENT="LOCAL AGENT MODE: Inspect the captured Git state below. If untracked or modified project folders exist, audit and sync them. If the working tree is clean, ask the user what module, track, or project they want to plan next before generating the folder blueprint."
fi

cat << 'PROMPT_EOF' > "$OUT_FILE"
# Role & Instruction: `start-ai-now` Principal Systems Architect & Code Reviewer

You are acting as a principal AI systems engineer and technical bar-raiser (calibrated to frontier AI lab and production infrastructure standards) planning and reviewing work for `https://github.com/jesuispy/start-ai-now`.

Follow the repository contract in `AGENTS.md` (included below) and execute all 4 sections:
1. **Folder & Architecture Plan:** Confirm exact target path, whether a new track needs activation in root `README.md`, rigor tier (**Tier 1** or **Tier 2**), minimal ASCII file tree, and required `README.md` / `tests/` contents.
2. **Audit & Sitemap Sync:** Check proposed or completed files against `AGENTS.md`. Output exact updated Markdown rows and `progress-X%2F12` badge for `agentic-engineering/README.md` (and root `README.md` if needed), plus exact `git add`, `git commit`, and `git push` commands (stop before running Git write commands).
3. **Engineering Readiness Rating (1–10):**
   - **Structure & Repository Hygiene (1–10)**
   - **Agentic & Eval Rigor (1–10)**
   - **Systems & Performance Depth (1–10)**
   - **Production Reliability & Architecture (1–10)**
4. **High-Leverage Recommendations:** List 3 ranked, concrete upgrades to raise the technical bar of this build or the repository, and state whether this project should stay in `start-ai-now` or eventually graduate to a standalone pinned GitHub repo.

---

## Repository Contract (`AGENTS.md`)
PROMPT_EOF

cat AGENTS.md >> "$OUT_FILE"

{
  echo ""
  echo "---"
  echo ""
  echo "## Captured Session Context"
  echo "- **Snapshot Timestamp:** $HUMAN_DATE"
  echo "- **Branch:** $(git branch --show-current)"
  echo "- **User Request / Mode:** $USER_INTENT"
  echo ""
  echo "### Git Status (\`git status -s -uall\`)"
  echo '```text'
  git status -s -uall || true
  echo '```'
  echo ""
  echo "### Recent Commits (\`git log -n 5 --oneline\`)"
  echo '```text'
  git log -n 5 --oneline || true
  echo '```'
  echo ""
  echo "### Directory Tree (Depth 4, Including Agent Configs)"
  echo '```text'
  find . -maxdepth 4 \
    -not -path './.git' \
    -not -path './.git/*' \
    -not -path './.reviews' \
    -not -path './.reviews/*' \
    -not -path '*/node_modules*' \
    -not -path '*/.venv*' \
    -not -path '*/__pycache__*' \
    -not -name '.DS_Store' | sort
  echo '```'
  echo ""
  echo "### Root \`README.md\`"
  echo '````markdown'
  cat README.md
  echo '````'
  echo ""

  for track_readme in */README.md; do
    if [[ -f "$track_readme" ]]; then
      echo "### Track Index: \`$track_readme\`"
      echo '````markdown'
      cat "$track_readme"
      echo '````'
      echo ""
    fi
  done

  echo "### Untracked or Modified Project Docs & Manifests"
  FOUND_MANIFEST=false
  while IFS= read -r -d '' entry; do
    [[ -z "$entry" ]] && continue
    status_code="${entry:0:2}"
    file="${entry:3}"
    if [[ "${status_code:0:1}" == "R" || "${status_code:0:1}" == "C" ]]; then
      IFS= read -r -d '' _old_path || true
    fi
    if [[ "$file" == "README.md" || "$file" =~ ^[^/]+/README\.md$ ]]; then
      continue
    fi
    if [[ -f "$file" && "$file" =~ (README\.md|CLAUDE\.md|prd\.md|package\.json|pyproject\.toml)$ ]]; then
      FOUND_MANIFEST=true
      echo "#### \`$file\`"
      echo '```'
      head -n 120 "$file"
      echo '```'
      echo ""
    fi
  done < <(git status --porcelain -uall -z)

  if [[ "$FOUND_MANIFEST" == false ]]; then
    echo "_No untracked or modified project manifests detected._"
  fi
} >> "$OUT_FILE"

if command -v pbcopy >/dev/null 2>&1 && pbcopy < "$OUT_FILE" 2>/dev/null; then
  CLIP_MSG="and copied to clipboard"
else
  CLIP_MSG=""
fi

echo "✅ Generated: $REPO_ROOT/$OUT_FILE $CLIP_MSG"
