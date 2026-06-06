# Open Design: Windows Implementation Guide

This guide provides specific instructions for implementing the **Open Design** ecosystem and **Spec-Driven Development (SDD)** workflow on Windows systems.

## 1. Environment Setup

### 1.1. Node.js & Package Management
- **Version**: Use **Node.js v24** (current stable for Open Design).
- **Manager**: Use **NVM (Node Version Manager)** for Windows to avoid permission issues and manage versions easily.
- **Package Manager**: Use **pnpm**. It is significantly faster on Windows due to its content-addressable storage.
  ```powershell
  corepack enable
  corepack prepare pnpm@latest --activate
  ```

### 1.2. Visual Studio Build Tools
Many native dependencies (like `node-gyp`) require C++ compilation.
- **Requirement**: Install [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/).
- **Workload**: Select **"Desktop development with C++"**.
- **Alternative**: Run the following in an Admin PowerShell:
  ```powershell
  npm install --global windows-build-tools
  ```

## 2. Command Line Patterns

### 2.1. PowerShell vs. Bash
While many guides use Bash, the Open Design toolkit on Windows is optimized for **PowerShell**.
- **Scripts**: The `specify` CLI automatically detects Windows and uses `.ps1` variants when available.
- **Execution Policy**: Ensure your execution policy allows local scripts:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

### 2.2. Common Windows Commands
- **Check Environment**: `specify check`
- **Init Project**: `specify init . --integration claude-code`

## 3. OpenCode Integration
**OpenCode** is the bridge between your design specs and the development environment.
- **Install**: `pnpm add -g @nexu-io/opencode`
- **Config**: Ensure `OPENCODE_PATH` is added to your User Environment Variables.

## 4. Troubleshooting
- **Path Lengths**: Windows has a 260-character path limit. Enable "Long Paths" in Windows settings or via registry if you encounter "file not found" errors in deep directory structures.
- **Line Endings**: Configure Git to use `LF` instead of `CRLF` to stay consistent with the Open Design standards:
  ```powershell
  git config --global core.autocrlf input
  ```

---

## 5. Open Design Kit CLI (v0.6.0)
To automate the checks and setup described in this guide, use the **Open Design Kit** script included in the root:
- **Command**: `.\open-design-kit.ps1`
- **Capabilities**: 
    - **Health Checks**: Node, Git, and Windows Long Path verification.
    - **Vibe Intelligence**: Qualitative aesthetic audit (Neural Density, Growth Momentum).
    - **v0.6.0 Standards**: Audits for **Laws of UX** (Working Memory safety) and **Typography Hierarchy**.
    - **Direct PDF Export**: Generate a high-fidelity vector PDF report of the current design state.

## 6. Runtime Design Mode (Vibe Engine)
The portal includes a built-in **Vibe Engine** for real-time aesthetic debugging.
- **Shortcut**: `Ctrl + Shift + D`
- **Features**: Toggle Sovereign AI states, switch between aesthetic presets (*Neural, Brutalist, Glass, Eco-Wealth*), and view the **Vibe Log** for AI collaboration traces.

---
*Derived from: open-design-windows-guide.md.pdf | Modernized for Open Design v0.6.0*
