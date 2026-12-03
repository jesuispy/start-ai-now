# 🚀 start-ai-now

> **Build. Break. Benchmark. Repeat.**  
> A hands-on AI engineering portfolio of modified builds, agentic workflows, and reproducible experiments.

![Status](https://img.shields.io/badge/status-active-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)
![Focus](https://img.shields.io/badge/focus-Agentic%20AI%20%7C%20Systems%20%7C%20Evals-blueviolet)
![Agents](https://img.shields.io/badge/LLM--agnostic-AGENTS.md-orange)

---

## 🧭 Quick Navigation

- [Active Learning Tracks](#active-learning-tracks)
- [How This Repo Works](#how-this-repo-works)
- [Engineering Standards](#engineering-standards)
- [Repository Contract (`AGENTS.md`)](./AGENTS.md)
- [License](./LICENSE)

---

<a id="active-learning-tracks"></a>

## 📂 Active Learning Tracks

| Track | What's Inside | Status | Jump In |
| :--- | :--- | :--- | :--- |
| **Agentic Engineering** | Spec-driven workflows, CLI/IDE agents, full-stack AI apps, `pgvector` semantic memory & automated audits | 🟢 Active | [`agentic-engineering/`](./agentic-engineering/) |
| **AI Infrastructure** | PyTorch, fine-tuning, quantization, vLLM & latency/VRAM benchmarks | 🔜 Coming Soon | — |
| **MCP & Multi-Agent Systems** | Model Context Protocol gateways, stateful agents & tool boundaries | 🔜 Coming Soon | — |
| **Independent Projects** | Original standalone builds outside any course | 🔜 Coming Soon | — |

---

<a id="how-this-repo-works"></a>

## ⚙️ How This Repo Works

Every project here is a **modified, independently implemented version**—never a raw tutorial dump.

- **Self-Contained:** Each project owns its own `package.json` or `pyproject.toml`, lockfile, and `.env.example`. Zero shared root dependency bloat.
- **Just-In-Time Growth:** No empty placeholder folders. Tracks and projects appear only when real, working code is ready to ship.
- **LLM-Agnostic:** Governed by a single model-neutral [`AGENTS.md`](./AGENTS.md) contract so any coding agent (Claude Code, Cursor, Codex, Gemini CLI, etc.) follows the exact same rules.

---

<a id="engineering-standards"></a>

## 🛡️ Engineering Standards

- **Two-Tier Rigor:**
  - **Tier 1 (Workflows & UI):** Working modified build, version-controlled agent configs, and a reproducible runbook with a **My Modifications** breakdown.
  - **Tier 2 (Core Systems & AI):** Everything in Tier 1 + automated `tests/` or `evals/` (`recall@k`, p95 latency, defect detection) with real recorded results.
- **Zero Fluff, Zero Secrets:** No `.env` files, API keys, model weights (`*.safetensors`, `*.gguf`, `*.pt`), or datasets over 5 MB.
- **Clean Git History:** Atomic Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`, `eval:`) with human-reviewed diffs.

---

## 📄 License

MIT License — see [`LICENSE`](./LICENSE) for details.
