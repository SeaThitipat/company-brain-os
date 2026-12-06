# Company Brain OS (`company-brain-os`)

Portable, project-agnostic multi-agent operating system (`Brain~/`) for **Web**, **Game**, **Hardware/MCU**, and **Research** projects.

- **Company Core (`00_Company_Rules/` + `Playbooks/`):** Reusable Tier 1–4 hierarchy, SOPs, and plug-in department playbooks.
- **Project Cartridge (`01_Project/`):** Project-specific overview, stack adapter (`PROJECT_STACK.md`), and enabled departments.
- **Automation & QA (`06_Tools/`):** Discord 9AM Morning Reporter (n8n + Ollama), Flowchart Studio, and framework-agnostic Playwright + Axe visual review template.

## Quick Start (Drop Into Any New Project)

```bash
# 1. Clone temporarily into your new project root
git clone --depth 1 https://github.com/SeaThitipat/company-brain-os.git _tmp_brain

# 2. Option A: Copy everything with the PowerShell initializer (pick project type)
powershell -ExecutionPolicy Bypass -File _tmp_brain/scripts/init-project.ps1 -Type web -Target .

#    Option B: Copy Brain~/ manually and delete unused Playbooks/Departments
#    (Available -Type values: web | game | mcu | research | all)

# 3. Remove the temporary clone so nothing extra stays on disk
rm -rf _tmp_brain
```

## Enabled Department Playbooks

| Playbook | Use When |
| :--- | :--- |
| `ART_DIRECTION_PLAYBOOK.md` | Defining Theme, Mood, Palette, Typography, and Liveliness Dials (`Web` or `Game`) |
| `DESIGN_UI_PLAYBOOK.md` | Any UI work — enforces mandatory **3-Concept Visual Gate** (Hybrid Mood -> 3 Live HTML/CSS PNGs), Visual Glossary for non-designers, framework-agnostic CSS tokens, `ui-ux-pro-max`, `antislop`, and Playwright + Axe QA |
| `RESEARCH_PLAYBOOK.md` | Market, technical, or academic research with Tier 1–3 citation rules |
| `HARDWARE_MCU_PLAYBOOK.md` | Embedded firmware, wiring/pinout tables, and hardware verification |

## Next Steps After Init
1. Fill `Brain~/01_Project/Overview.md` and `Brain~/01_Project/PROJECT_STACK.md`.
2. Fill enabled files in `Brain~/01_Project/Departments/`.
3. Add `Brain~/` and `.visual-review/` to your project `.gitignore` if you want local-only agent memory.
4. Prompt your AI agent: *"Read `Brain~/AGENTS.md` and take the Tier 1 Director (or Tier 2 Lead) seat."*
