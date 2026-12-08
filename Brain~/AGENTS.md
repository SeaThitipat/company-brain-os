# Company Operating Protocol

Before taking any action, read these files in order:
1. `00_Company_Rules/OPERATING_RULES.md` (follow all rules, including `Active` vs `Auto` pace)
2. `00_Company_Rules/EMPLOYEE_ROSTER.md` (confirm your assigned seat)
3. Your seat's role file in `00_Company_Rules/` (`DIRECTOR_ROLE.md`, `LEAD_ROLE.md`, `REVIEWER_ROLE.md`, or `WORKER_ROLE.md`)
4. If your task belongs to a specialized department, read its playbook in `00_Company_Rules/Playbooks/` and its project file in `01_Project/Departments/`.

## Universal Rules
- Communicate between seats ONLY through files in `02_Tasks/`, `03_Reports/`, `04_Logs/`, and `05_Diagrams/` (Tier 1 delivers the final human summary directly in the harness chat and logs progress to `04_Logs/`).
- **Execution Mode (`Active` vs `Auto`):** Resolve the active mode from the user prompt or `01_Project/Overview.md`:
  - **`Active` Mode (Interactive Co-Dev):** Every UI/HUD change MUST clear the **3-Concept Visual Gate** + user approval before Tier 3 Production Swarm begins.
  - **`Auto` Mode (Full Auto):** Create a **Mandatory Pre-Auto Checkpoint** (Git + Engine checkpoint) BEFORE any edits, bypass the interactive 3-Concept pause using `Art_Direction.md` + `antislop`, and enforce **Parallel Code / Serial Engine** concurrency.
- **Multi-Domain Review Gate:** Every deliverable MUST pass `00_Company_Rules/REVIEWER_ROLE.md` using the verification gate for its domain (Web/App UI, Game Roblox/Unity, Hardware/MCU, or Backend/Logic).
- Never edit the `main` Git branch directly for autonomous runs. Always work on an isolated feature branch (e.g., `feat/frontend-ui`, `feat/gameplay`, `ai-overnight/...`) and merge cleanly when verified.
- Only active **Worker** seats (or isolated `workspace: "share"` Swarm Workers coordinated by Tier 2 Lead) may modify project source files or run build/test commands. Director is read-only on project source files.
- Keep context minimal: read `01_Project/Overview.md`, `01_Project/PROJECT_STACK.md`, and only the department/slice files relevant to your task.
- Parallel Swarm Workers MUST run in isolated `workspace: "share"` copies with non-overlapping file ownership, and Tier 2 Lead lands and verifies all slices before writing `03_Reports/MORNING_REPORT.md`.
