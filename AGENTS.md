<!-- SPECKIT START -->
Current Plan: [specs/004-tailwind-daisyui-modernization/plan.md](specs/004-tailwind-daisyui-modernization/plan.md)
Technology Stack: Vite, Tailwind CSS v4, DaisyUI v5.
<!-- SPECKIT END -->

## Local Tooling
- **Praison AI Swarm**: Orchestrates the multi-agent builder stack. Run via `praison` (or `.\tools\praison.ps1` / `.\tools\praison.cmd`). You can isolate execution to a specific agent using `praison --agent <AgentName> "Prompt"` to save API quota, and adjust LiteLLM retry limits.
- **Ruflo Gemini**: Swarm manager for the Wealth Swarm, configured via `.gemini-flow/config.yaml`. Run via `ruflo status` or `ruflo run`.
- **Spec Kit**: Spec-driven development from Codex. Prefer `.\tools\specify.cmd` or the `specify` command.
- **Open Design**: Rebuild elements with `od-build` or launch in the background with `od-web` (or `.\tools\open-design-build.cmd`/`web.cmd`).
- **ScrapeGraphAI**: Setup the python virtual environment with `sg-setup` (or `.\tools\scrapegraph-setup.cmd`), and execute scraper code with `sg-python` (or `.\tools\scrapegraph-python.cmd`).
- **JCode**: Binary coding harness, run using `jcode`.
- **OpenSpace**: Self-repair and skills syncing framework. Runs checks against `.agents/skills/`. Refresh via `site-sync` (or `.\tools\site-toolchain-sync.ps1`).
- **Alacritty**: High-performance GPU-accelerated terminal. Run using `alacritty` (or `.\tools\alacritty.exe`).
- **Stitch**: Integrated as a Gemini extension for deep web analysis and financial harvesting.
- **IRIS AI**: Integrated as a Gemini extension for autonomous Neural OS control, Phantom Coder keystroke injection, and kernel-level execution.
- **Agentic API Server Daemon**: Zero-dependency python daemon running on `http://localhost:8000` via `python tools/server.py` (or `.\tools\start-server.cmd`). Exposes endpoints `/api/status`, `/api/run-praison`, `/api/run-scrape`, and `/api/run-sync` to route live inputs from the front-end Wealth Harness terminal directly to command-line tool workflows.

## IDE Integration
- **Gemini Code Assist**: Official VS Code extension (`Google.geminicodeassist` v2.82.0) providing AI-assisted development, real-time code completion, and deep Gemini API integration within the editor. Install via PowerShell helper `Install-GeminiCodeAssist` or from the VS Marketplace: [https://open-vsx.org/vscode/item?itemName=Google.geminicodeassist](https://open-vsx.org/vscode/item?itemName=Google.geminicodeassist).
- **Gemini CLI Companion**: Official VS Code extension (`google.gemini-cli-vscode-ide-companion` v0.20.0) enabling the Gemini CLI with direct access to inspect active editor buffers, track cursor position, and apply bidirectional workspace modifications. Install via PowerShell helper `Install-GeminiCliCompanion` or from the VS Marketplace: [https://open-vsx.org/vscode/item?itemName=Google.gemini-cli-vscode-ide-companion](https://open-vsx.org/vscode/item?itemName=Google.gemini-cli-vscode-ide-companion).
- **Codex Agent**: Official VS Code extension (`openai.chatgpt` v26.422.30944) providing OpenAI's coding agent capabilities for real-time AI pair programming, codebase analysis, and Spec Kit scaffolding. Install via PowerShell helper `Install-CodexAgent` or from the VS Marketplace: [https://open-vsx.org/vscode/item?itemName=openai.chatgpt](https://open-vsx.org/vscode/item?itemName=openai.chatgpt).



