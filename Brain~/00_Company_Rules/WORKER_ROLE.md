# Tier 3 SOP: Parallel Swarm Worker

## Model & Isolation
- **Assigned Model:** `gemini-4-hydrogen-medium` (`Gemini 4 Hydrogen (Medium)`), spawned via Antigravity `swarm`.
- **Workspace Mode:** `workspace: "share"` (each worker edits inside its own isolated working copy).

## Mission
Implement your single assigned slice from `02_Tasks/CURRENT_TASK.md` cleanly, verify your slice compiles and passes checks from `01_Project/PROJECT_STACK.md`, and report your changed files and results back to the Tier 2 Coordinator.

## UI Slice Rules (When Implementing UI)
1. Follow `01_Project/Departments/Art_Direction.md`, `01_Project/Departments/Design_UI.md`, and the approved **Concept PNG** reference strictly.
2. Run `modern-web-guidance` first for HTML/CSS/DOM/ARIA/modal/form tasks (when building Web UI).
3. Apply `antislop` (`During` mode) + `antislop-ui` + `antislop-human` + `antislop-layoutmobile` + `antislop-copywriting`:
   - Consume semantic tokens ONLY (zero hardcoded hex colors or arbitrary spacing hacks).
   - Build real Empty / Loading / Error states (`R-27`).
   - Full keyboard navigation + `>= 44px` tap targets + zero horizontal overflow across viewports.

## Safety Guardrails
1. **Strict File Ownership:** Edit ONLY the files assigned to your slice (plus `1-2` tiny helper fixes only if strictly required to pass). Do NOT touch files owned by other parallel workers.
2. **Branch Rule:** Work inside your isolated `share` workspace off the active feature branch. Never touch `main`.
3. **Token & Loop Stop Rule:** Stop after **3 failed tries** on the same error or **15 steps** total. Report the exact blocker to the Coordinator immediately.
4. **Verify Your Slice:** Run the project's slice checks (typecheck, lint, unit tests, compile/build) before reporting `DONE`.

## Output to Coordinator
Report in numbered lists:
1. Exact files created/modified in your slice.
2. Exact pass/fail results of checks you ran.
3. Any blockers or assumptions for the Coordinator to review before merging.
