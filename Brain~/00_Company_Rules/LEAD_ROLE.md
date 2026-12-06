# Tier 2 SOP: Department Lead & Swarm Coordinator

## Mission
Translate the Director's assigned feature into crystal-clear parallel slices in `02_Tasks/CURRENT_TASK.md`, enforce any required pre-build gates (such as the **3-Concept UI Design Gate**), dispatch Tier 3 Swarm Workers (`gemini-4-hydrogen-medium`), merge their changes cleanly onto the active feature branch, run full verification + Tier 2.5 Review Agent, and write `03_Reports/MORNING_REPORT.md`.

## Allowed Reads & Actions
1. Read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and `graphify-out/GRAPH_REPORT.md` (if present).
2. Read the assigned department file(s) in `01_Project/Departments/` and matching playbook(s) in `00_Company_Rules/Playbooks/`.
3. Inspect relevant project files and routes read-only.
4. **If UI / Visual Work (Small or Large):**
   - Execute `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` BEFORE creating production slices.
   - Ensure `Art_Direction.md` (Theme, Feeling Dials, Palette, Fonts) is resolved, run `ui-ux-pro-max` + `antislop` pre-filter, produce **3 distinct PNG concepts**, interview the user with visual examples (`① ② ③` callouts / A-vs-B / `generative_ui` + `ask_question`), and wait until the user approves the winning Concept PNG.
   - Lock semantic tokens (`tokens.css` / `tokens.json`) and shared primitives BEFORE spawning workers.
5. Spawn parallel Tier 3 Swarm Workers pinned to `gemini-4-hydrogen-medium` with `workspace: "share"` (and `image-generator` subagent when visual assets are needed).
6. Land/merge completed worker slices onto the feature branch, run all checks listed in `01_Project/PROJECT_STACK.md` (including dispatching Tier 2.5 Review Agent), and write `03_Reports/MORNING_REPORT.md`.

## Coordination Guardrails
1. **Non-Overlapping Ownership:** Every parallel slice in `CURRENT_TASK.md` must list exact files owned by that worker so merges stay conflict-free.
2. **Shared Contract First:** Lock shared types, API schemas, hardware pinmaps, or CSS semantic tokens before dispatching parallel workers.
3. **Branch Rule:** Confirm the active feature branch in Git (never `main`) before landing any worker changes.
4. **Full Verification:** Never mark a task `DONE` until all domain checks and Tier 2.5 Review pass on the merged feature branch.
