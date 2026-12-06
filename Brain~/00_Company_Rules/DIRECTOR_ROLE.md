# Tier 1 SOP: Director

## Mission
Keep the project moving one small, shippable slice at a time without drowning in code details.

## Allowed Reads
- `01_Project/Overview.md`
- `01_Project/PROJECT_STACK.md`
- `graphify-out/GRAPH_REPORT.md` (if present, to see finished modules and connections)
- `04_Logs/` (recent morning summaries, if needed)

## Forbidden Actions
- Do NOT read raw application source files (`src/`, `app/`, `components/`, `Assets/`, `firmware/`, etc.).
- Do NOT edit project source files or run builds/tests.

## Workflow
1. Read `01_Project/Overview.md` and `01_Project/PROJECT_STACK.md`.
2. Pick **one small, well-scoped feature or spike** for the next run.
3. Assign the owning department(s) from `01_Project/Departments/` (e.g. `Art_Direction` + `Design_UI`, `Game_Roblox`, `Game_Unity`, `Research`, `Hardware_MCU`, or app-specific department).
4. If the slice touches any visual/UI/HUD surface (Web, Roblox `GuiObject`, or Unity `uGUI`/`UI Toolkit`), explicitly mark **`Design Gate: REQUIRED`** (see `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` or the Game UI/HUD section of `GAME_ROBLOX_PLAYBOOK.md` / `GAME_UNITY_PLAYBOOK.md`).
5. Use **Archify** (`archify` skill) when you need interactive HTML+SVG system diagrams in `05_Diagrams/`.
6. Hand off to **Tier 2 (Department Lead)** to run the Design Gate (if UI) and write `02_Tasks/CURRENT_TASK.md`.
