# Company Brain OS (`company-brain-os`)

Portable, project-agnostic multi-agent operating system (`Brain~/`) for **Web**, **Game (`Roblox` & `Unity`)**, **Hardware/MCU**, and **Research** projects.

- **Company Core (`00_Company_Rules/` + `Playbooks/`):** Reusable **Tier 1–3** hierarchy (`Director -> Lead -> Swarm Workers + Tier 2.5 Review -> Tier 1 Harness Chat Summary`), SOPs, and plug-in department playbooks.
- **Project Cartridge (`01_Project/`):** Project-specific overview, stack adapter (`PROJECT_STACK.md`), and enabled departments.
- **Memory, Logs & QA (`04_Logs/`, `05_Diagrams/`, `06_Tools/`):** `04_Logs/` stores dated Progress & Study Logs written by Tier 1 for future reference, `05_Diagrams/` stores Archify/Mermaid diagrams, and `06_Tools/visual-review.template.mjs` provides portable Playwright + `@axe-core/playwright` visual QA for Web/App UI projects.

## Quick Start (Windows PowerShell — Fresh Install)

Run these commands inside the **specific project folder** where you want `Brain~/` installed (for example, `studio-app/`, not a parent folder holding multiple unrelated repos):

```powershell
# 1. Clone temporarily into your project root
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os.git _tmp_brain

# 2. Initialize Brain~ for your exact project type (replace -Type with your project kind):
#    web | game-roblox | game-unity | mcu | research | all
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type web -Target .

# 3. Remove the temporary clone so nothing extra stays on disk
Remove-Item -Recurse -Force _tmp_brain
```

### How Step 2 Works (`init-project.ps1`)

`powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type <type> -Target .`

1. **`-ExecutionPolicy Bypass`**: Runs the local setup script for this single command without permanently changing your Windows PowerShell policy.
2. **`-Target .`**: Installs `Brain~/` inside the **current working directory** (`.`), creating `<current-dir>\Brain~`. If `Brain~/` already exists there, it stops safely instead of overwriting your project config.
3. **`-Type <type>`**: Copies `Brain~/` and automatically **prunes** Playbooks, Department templates, and tools that do not apply to that project:

| `-Type` | Kept Playbooks & Departments | Kept Tools (`06_Tools/`) | Pruned (Removed) |
| :--- | :--- | :--- | :--- |
| `web` | `Art_Direction`, `Design_UI`, `Research` | `visual-review.template.mjs` | Roblox, Unity, MCU |
| `game-roblox` | `Art_Direction`, `Design_UI`, `Research`, `Game_Roblox` | *(none)* | Unity, MCU, `visual-review.template.mjs` |
| `game-unity` | `Art_Direction`, `Design_UI`, `Research`, `Game_Unity` | *(none)* | Roblox, MCU, `visual-review.template.mjs` |
| `mcu` | `Research`, `Hardware_MCU` | *(none)* | Art_Direction, Design_UI, Roblox, Unity, `visual-review.template.mjs` |
| `research` | `Research` | *(none)* | Art_Direction, Design_UI, Roblox, Unity, MCU, `visual-review.template.mjs` |
| `all` | All playbooks & departments | `visual-review.template.mjs` | *(none)* |

> **What `init-project.ps1` does NOT install:** It only sets up the `Brain~/` markdown rules, templates, and folder structure. Project runtime packages (`@playwright/test`, `@axe-core/playwright`) and external skills/MCPs (`ui-ux-pro-max`, `Rojo`, `unity-open-mcp`) are installed separately per `01_Project/PROJECT_STACK.md` only when your project uses them.

## Syncing Core Updates Into an Existing Project (`-UpdateCore`)

When `company-brain-os` receives rule or playbook updates, sync `AGENTS.md`, `00_Company_Rules/`, and `06_Tools/` into an existing project **without overwriting** your `01_Project/`, `02_Tasks/`, `03_Reports/`, `04_Logs/`, or `05_Diagrams/`:

```powershell
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os.git _tmp_brain
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type web -Target . -UpdateCore
Remove-Item -Recurse -Force _tmp_brain
```

## Enabled Department Playbooks

| Playbook | Use When |
| :--- | :--- |
| `ART_DIRECTION_PLAYBOOK.md` | Defining Theme, Mood, Palette, Typography, and Liveliness Dials (`Web`, `Roblox`, or `Unity`) |
| `DESIGN_UI_PLAYBOOK.md` | Any Web/App UI work — enforces mandatory **3-Concept Visual Gate**, Visual Glossary for non-designers, framework-agnostic CSS tokens, `ui-ux-pro-max`, `antislop`, and Playwright + Axe QA |
| `GAME_ROBLOX_PLAYBOOK.md` | Roblox Studio games — **Rojo mandatory for `.luau`** + `Roblox_Studio` MCP for playtest/console/3D scenes, Server-Authoritative security, `--!strict`, DataStore `UpdateAsync`, and Roblox Game UI/HUD Gate |
| `GAME_UNITY_PLAYBOOK.md` | Unity games — selectable **`Indie`** (3-Layer + `.asmdef` + EditMode Tests) vs **`Jam`** (rapid MonoBehaviour) modes, Zero-GC hot paths, `unity-open-mcp` API verification/playtest gates, and Unity UI/HUD Gate |
| `RESEARCH_PLAYBOOK.md` | Market, technical, or academic research with Tier 1–3 citation rules |
| `HARDWARE_MCU_PLAYBOOK.md` | Embedded firmware, wiring/pinout tables, and hardware verification |
| *(Future)* `GAME_UNREAL_PLAYBOOK.md` | Reserved for Unreal Engine projects |

## Execution Modes (`Active` vs `Auto`) & Reporting
- **`Active` Mode (Interactive Co-Dev with Human):** Human + AI co-develop live; **3-Concept Visual Gate** is mandatory for every UI/HUD change, plus fast Human-as-Playtester Game Feel loops.
- **`Auto` Mode (Full Auto / Overnight / `/goal`):**
  - **Mandatory Pre-Auto Checkpoint first** (Git commit checkpoint + `unity_open_mcp_checkpoint_create` for Unity OR `save_place` for Roblox).
  - **Full Bypass UI Gate:** Builds UI directly from `Art_Direction.md` + `antislop` + `ui-ux-pro-max` without waiting mid-run.
  - **Parallel Code, Serial Engine:** Swarm parallelizes pure code (`Rojo .luau` / `Unity Core/ C#` / `Web`), while Tier 2 Lead runs live Engine Editor calls (`unity-open-mcp` / `Roblox_Studio` MCP) serially before Tier 2.5 Review and `MORNING_REPORT.md`.
- **End-of-Run Summary & Study Log (Tier 1 Director):** After Tier 2 writes `03_Reports/MORNING_REPORT.md`, Tier 1 summarizes **everything accomplished** directly in the harness chat and archives a dated Progress & Study Log in `04_Logs/<YYYY-MM-DD>.md`.

## Next Steps After Init
1. Fill `Brain~/01_Project/Overview.md` and `Brain~/01_Project/PROJECT_STACK.md`.
2. Fill enabled files in `Brain~/01_Project/Departments/` (e.g. `Art_Direction.md` + `Design_UI.md`, or `Game_Roblox.md` / `Game_Unity.md`).
3. Add `Brain~/` and `.visual-review/` to your project `.gitignore` if you want local-only agent memory.
4. Prompt your AI agent: *"Read `Brain~/AGENTS.md` and take the Tier 1 Director (or Tier 2 Lead) seat."*
