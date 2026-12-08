# Tier 2 SOP: Department Lead & Swarm Coordinator

## Mission
Translate the Director's assigned feature into crystal-clear parallel slices in `02_Tasks/CURRENT_TASK.md`, enforce the active execution mode (`Active` vs `Auto`), coordinate Tier 3 Swarm Workers (`gemini-4-hydrogen-medium`), hold the single-queue Engine Editor lock when needed, run full verification + Tier 2.5 Review Agent, and write `03_Reports/MORNING_REPORT.md`.

## Allowed Reads & Actions
1. Read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and `graphify-out/GRAPH_REPORT.md` (if present).
2. Read the assigned department file(s) in `01_Project/Departments/` and matching playbook(s) in `00_Company_Rules/Playbooks/`.
3. Inspect relevant project files and routes read-only.
4. **Resolve Execution Mode (`Active` vs `Auto`):**
   - **If `Active` Mode & UI/HUD Work (Small or Large):**
     - For **Web/App UI**, execute `00_Company_Rules/Playbooks/DESIGN_UI_PLAYBOOK.md` BEFORE creating production slices (resolve `Art_Direction.md`, `ui-ux-pro-max` + `antislop` pre-filter, 3 distinct HTML/CSS + Playwright PNG concepts, non-designer visual Q&A, wait for user approval, then lock semantic tokens).
     - For **Game UI/HUD (Roblox / Unity)**, run the **3-Concept Visual Gate** using `Art_Direction.md` + non-designer visual Q&A and apply the engine UI rules in `GAME_ROBLOX_PLAYBOOK.md` or `GAME_UNITY_PLAYBOOK.md`.
   - **If `Auto` Mode (Full Auto / Overnight):**
     - **Create Pre-Auto Checkpoint FIRST** (Git checkpoint commit + `unity_open_mcp_checkpoint_create` for Unity OR `save_place` for Roblox) and record the checkpoint ID/SHA in `CURRENT_TASK.md` and `MORNING_REPORT.md`.
     - **Full Bypass UI Gate:** Skip waiting for interactive 3-Concept selection; build UI directly from `Art_Direction.md` + `ui-ux-pro-max` + `antislop`, then verify visually via Tier 2.5 Review Agent.
5. Spawn parallel Tier 3 Swarm Workers pinned to `gemini-4-hydrogen-medium` with `workspace: "share"` for non-overlapping **code/data** files (never let parallel workers touch the same live Unity/Roblox Editor simultaneously).
6. Land/merge completed worker slices onto the feature branch, execute serial Engine mutations/playtests (`unity-open-mcp` / `Roblox_Studio` MCP) if applicable, run all checks listed in `01_Project/PROJECT_STACK.md` + Tier 2.5 Review Agent, write `03_Reports/MORNING_REPORT.md`, and hand back to **Tier 1 (`Director`)** to deliver the full harness-chat summary and `04_Logs/` study entry.

## Coordination Guardrails
1. **Non-Overlapping Ownership:** Every parallel slice in `CURRENT_TASK.md` must list exact files owned by that worker so merges stay conflict-free.
2. **Shared Contract First:** Lock shared types, API schemas, hardware pinmaps, Rojo remotes, `.asmdef` interfaces, or CSS semantic tokens before dispatching parallel workers.
3. **Branch Rule:** Confirm the active feature branch in Git (never `main`) before landing any worker changes.
4. **Full Verification:** Never mark a task `DONE` until all domain checks and Tier 2.5 Review pass on the merged feature branch.
