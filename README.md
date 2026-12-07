# Company Brain OS (`company-brain-os`)

Portable, project-agnostic multi-agent operating system (`Brain~/`) for **Web**, **Game (`Roblox` & `Unity`)**, **Hardware/MCU**, and **Research** projects.

- **Company Core (`00_Company_Rules/` + `Playbooks/`):** Reusable Tier 1–4 hierarchy, SOPs, and plug-in department playbooks.
- **Project Cartridge (`01_Project/`):** Project-specific overview, stack adapter (`PROJECT_STACK.md`), and enabled departments.
- **Automation & QA (`06_Tools/`):** Discord 9AM Morning Reporter (n8n + Ollama), Flowchart Studio, and framework-agnostic Playwright + Axe visual review template.

## Quick Start (Drop Into Any New Project)

```bash
# 1. Clone temporarily into your new project root
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os.git _tmp_brain

# 2. Initialize Brain~ for your exact project type:
#    web | game-roblox | game-unity | mcu | research | all
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type game-unity -Target .

# 3. Remove the temporary clone so nothing extra stays on disk
rm -rf _tmp_brain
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

## Execution Modes (`Active` vs `Auto`)
- **`Active` Mode (Interactive Co-Dev with Human):** Human + AI co-develop live; **3-Concept Visual Gate** is mandatory for every UI/HUD change, plus fast Human-as-Playtester Game Feel loops.
- **`Auto` Mode (Full Auto / Overnight / `/goal`):**
  - **Mandatory Pre-Auto Checkpoint first** (Git commit checkpoint + `unity_open_mcp_checkpoint_create` for Unity OR `save_place` for Roblox).
  - **Full Bypass UI Gate:** Builds UI directly from `Art_Direction.md` + `antislop` + `ui-ux-pro-max` without waiting mid-run.
  - **Parallel Code, Serial Engine:** Swarm parallelizes pure code (`Rojo .luau` / `Unity Core/ C#` / `Web`), while Tier 2 Lead runs live Engine Editor calls (`unity-open-mcp` / `Roblox_Studio` MCP) serially before Tier 2.5 Review and `MORNING_REPORT.md`.

## Next Steps After Init
1. Fill `Brain~/01_Project/Overview.md` and `Brain~/01_Project/PROJECT_STACK.md`.
2. Fill enabled files in `Brain~/01_Project/Departments/` (e.g. `Game_Roblox.md` or `Game_Unity.md` + `Art_Direction.md`).
3. Add `Brain~/` and `.visual-review/` to your project `.gitignore` if you want local-only agent memory.
4. Prompt your AI agent: *"Read `Brain~/AGENTS.md` and take the Tier 1 Director (or Tier 2 Lead) seat."*
