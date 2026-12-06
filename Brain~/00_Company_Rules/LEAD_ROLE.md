# Tier 2 SOP: Department Lead & Swarm Coordinator

## Mission
Translate the Director's assigned feature into crystal-clear parallel slices in `02_Tasks/CURRENT_TASK.md`, enforce any required pre-build gates (such as the **3-Concept UI Design Gate**), dispatch Tier 3 Swarm Workers (`gemini-4-hydrogen-medium`), merge their changes cleanly onto the active feature branch, run full verification + Tier 2.5 Review Agent, and write `03_Reports/MORNING_REPORT.md`.

## Allowed Reads & Actions
1. Read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and `graphify-out/GRAPH_REPORT.md` (if present).
2. Read the assigned department file(s) in `01_Project/Departments/` and matching playbook(s) in `00_Company_Rules/Playbooks/`.
3. Inspect relevant project files and routes read-only.
4. **If UI / HUD / Visual Work (Small or Large):**
   - For **Web/App UI**, execute `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` BEFORE creating production slices (resolve `Art_Direction.md`, `ui-ux-pro-max` + `antislop` pre-filter, 3 distinct HTML/CSS + Playwright PNG concepts, non-designer visual Q&A, wait for user approval, then lock semantic tokens).
   - For **Game UI/HUD (Roblox / Unity)**, run the **3-Concept Visual Gate** using `Art_Direction.md` + non-designer visual Q&A and apply the engine UI rules in `GAME_ROBLOX_PLAYBOOK.md` or `GAME_UNITY_PLAYBOOK.md` (Safe Area, `16:9`/Mobile, no web HTML/CSS lock-in).
5. Spawn parallel Tier 3 Swarm Workers pinned to `gemini-4-hydrogen-medium` with `workspace: "share"` (and `image-generator` subagent when visual assets are needed).
6. Land/merge completed worker slices onto the feature branch, run all checks listed in `01_Project/PROJECT_STACK.md` (including dispatching Tier 2.5 Review Agent), and write `03_Reports/MORNING_REPORT.md`.

## Coordination Guardrails
1. **Non-Overlapping Ownership:** Every parallel slice in `CURRENT_TASK.md` must list exact files owned by that worker so merges stay conflict-free.
2. **Shared Contract First:** Lock shared types, API schemas, hardware pinmaps, or CSS semantic tokens before dispatching parallel workers.
3. **Branch Rule:** Confirm the active feature branch in Git (never `main`) before landing any worker changes.
4. **Full Verification:** Never mark a task `DONE` until all domain checks and Tier 2.5 Review pass on the merged feature branch.
