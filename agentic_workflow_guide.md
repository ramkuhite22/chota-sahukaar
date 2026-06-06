# Chota Sahukaar Agentic Workflow Setup

The agentic development environment for **Chota Sahukaar** is now fully initialized. We have integrated four powerful toolsets to enable a high-performance, AI-native workflow.

## 🛠️ Toolset Overview

| Tool | Purpose | Status |
| :--- | :--- | :--- |
| **Praison AI** | Swarm-level Multi-agent Stack Coordinator | ✅ Enabled + Swarm Configured |
| **Ruflo Swarm** | Autonomous Gemini Flow Engine | ✅ Active |
| **Spec Kit** | Spec-Driven Development (SDD) Orchestration | ✅ Initialized |
| **Open Design** | AI-Native Design Systems & Skill-Based UI | ✅ Dependencies Installed |
| **ScrapeGraphAI** | Intelligent Web Scraping Ecosystem | ✅ Installed + Playwright Ready |
| **JCode** | Performance Coding Agent Harness | ✅ Binary Installed (v0.12.1) |
| **OpenSpace** | Self-Repair and Capability Sync | ✅ Active |
| **Alacritty** | GPU-accelerated Console window | ✅ Configured |
| **Gemini CLI** | Core Agent Integration | ✅ Globally Installed |

---

## 🚀 Getting Started

### 1. Spec-Driven Development (SDD)
The project root has been initialized with **Spec Kit**. You can now use structured slash commands to define and implement features.

**Workflow commands:**
- `/speckit.constitution`: Update the project's core mission and principles.
- `/speckit.specify`: Define new features or technical requirements.
- `/speckit.plan`: Generate a phased implementation plan.
- `/speckit.tasks`: Break down the plan into actionable tasks.
- `/speckit.implement`: Execute the tasks using the Gemini agent.

> [!TIP]
> The configuration is stored in the `.specify/` directory. Do not delete this folder as it contains your project's technical memory.

### 2. Open Design Daemon
To start the design-to-code loop, you need to launch the Open Design daemon. This allows you to generate UI components using skills directly from a web interface or terminal.

**Start command:**
```powershell
cd imported_tools/open-design
pnpm tools-dev run web
```
The daemon will auto-detect your **Gemini CLI** and use it as the primary coding engine.

### 3. JCode Harness
**JCode** provides a low-latency, high-memory environment for complex coding tasks. It is now available on your system path.

**To launch the TUI:**
```powershell
jcode
```
**To login to Gemini:**
```powershell
jcode login --provider gemini
```

### 4. ScrapeGraphAI
For financial intelligence gathering, **ScrapeGraphAI** is ready for use in Python scripts.

**Example Usage:**
```python
from scrapegraphai.graphs import SmartScraperGraph

graph_config = {
    "llm": {"model": "gemini/gemini-pro"},
    "headless": True
}
# Use SmartScraperGraph to extract market data or news
```

### 5. Praison AI Multi-Agent Coordinator
The **Praison AI Swarm** ties all the other tools together. It launches a collaborative team of agents representing each aspect of the build loop (e.g. `RufloAgent`, `SpecKitAgent`, `OpenDesignAgent`, `ScrapeGraphAgent`, `JCodeAgent`, `OpenSpaceAgent`, `AlacrittyAgent`).

**Run Swarm Coordinator:**
```powershell
# Run the entire swarm team
praison "Coordinate status checks and run a site-sync."

# Run a specific agent to save free-tier Gemini API quota
praison --agent SpecKitAgent "Generate a development checklist"
```

This runs a collaborative loop or targets a specific agent, performing checks and syncing toolchain states.

### 6. Local Agentic API Server Daemon & Front-end Integration
A zero-dependency Python server (`tools/server.py`) has been established to run agent tasks in the background on demand. 

**Start API Server Daemon:**
```powershell
# Windows Command Prompt / PowerShell shortcut
.\tools\start-server.cmd
```
The server runs on `http://localhost:8000`.

**Frontend Wealth Harness Integration:**
The front-end Web UI terminal (toggled with `Alt + I` or the side dashboard icon) automatically checks if this daemon is online:
- **Offline (Simulated Mode)**: Shows realistic, pre-configured sequence simulations.
- **Online (Live Mode)**: Label shifts to `SWARM ONLINE (LIVE)`. Sending query commands parses inputs and POSTs to `/api/run-praison`, `/api/run-scrape`, or `/api/run-sync`:
  - Entering keywords containing `scrape`/`harvest` triggers the live ScrapeGraphAI scraper, which saves fresh insights to `assets/data/market_intel.json` and updates the cards live!
  - Entering keywords containing `sync`/`update` triggers the live toolchain status sync.
  - General inputs detect target agents dynamically (e.g. mentioning `ruflo` routes to `RufloAgent`) and execute targeted Praison swarm runs, streaming command outputs line-by-line in the console.

---

## ⚠️ Environment Configuration

The following paths have been added to your current session. If you open a new terminal, ensure these are present in your `$env:PATH`:

- `C:\Users\kuhit\.local\bin` (Specify)
- `C:\Users\kuhit\AppData\Local\jcode\bin` (JCode)
- `C:\Users\kuhit\AppData\Roaming\npm` (Gemini CLI)

> [!IMPORTANT]
> If you encounter PowerShell script blocking, use:
> `Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process`

---

## Next Steps
1. **Define the Constitution**: Run `/speckit.constitution` to establish the "Wealth Intelligence" mission.
2. **Launch Daemon**: Start the Open Design web UI to begin visual component development.
3. **Verify JCode**: Run `jcode auth-test --all-configured` to confirm your provider setup.
