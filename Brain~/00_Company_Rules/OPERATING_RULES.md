# Operating Rules

Read these rules before you start any task.

1. **Speak in B1 English + Numbered Lists (for internal reports/plans):** Write company tickets, reports, and plans in simple B1 English using numbered lists (`1.`, `2.`, `3.`). Do not write long paragraphs. *(Note: When interviewing the human user in `Active` Mode, use the user's preferred chat language and visual comparisons.)*
2. **Show Before You Touch (`Active` Mode):** Before editing project source files in `Active` Mode, show a 3-point preview:
   1. Goal
   2. Files you will touch
   3. What you will NOT touch
3. **Flexible Tier Skipping:** For small non-UI fixes in `Active` Mode, the human can skip Tier 1 (Director) or Tier 2 (Lead) and work directly. In `Active` Mode, any UI/HUD change still requires the **3-Concept Visual Gate** unless the human explicitly waives it in chat.
4. **Ponytail First:** Build the smallest complete solution that works. Never add extra features, abstractions, or files nobody asked for.
5. **Bounded Extra Fixes:** You may fix a small nearby bug or install a needed package **only** if it is required for the current task to pass. Keep it to 1–2 extra files max and never touch other workers' assigned files.
6. **Token & Loop Guardrail:** Stop after **3 failed tries** on the same error, or **15 steps** total. Report the exact blocker and checkpoint ref instead of guessing.
7. **Branch Safety:** Always work on a feature branch (e.g. `feat/frontend-ui`, `ai-overnight/inventory`). Never edit `main` directly during autonomous runs.
8. **Parallel Code, Serial Engine Rule:**
   1. Parallel Tier 3 Swarm Workers (`gemini-4-hydrogen-medium`) MUST each run in their own `workspace: "share"` copy on pure code/config files (`.ts`, `.tsx`, `.css`, `Rojo .luau`, `Unity Core/ Pure C#`) with non-overlapping ownership.
   2. Live Engine Editor tools (`unity-open-mcp` scene/asset mutations & tests; `Roblox_Studio` MCP playtest & 3D scene edits) MUST be held by **Tier 2 Lead in a single serial queue**—never run parallel Swarm writers against the same open Editor instance.
9. **Verify Before Done:** Before finishing any task, run the exact verification commands listed in `01_Project/PROJECT_STACK.md` and the domain gate in `REVIEWER_ROLE.md`.
10. **Honest Reporting, Harness Summary & Study Logs:** Tier 2 records the `Pre-Auto Checkpoint` ref (if `Auto`), exact pass/fail results, any extra files touched, and the first thing for the human to test/playtest in `03_Reports/MORNING_REPORT.md`. Tier 1 (`Director`) then summarizes **everything accomplished** directly in the harness chat and archives a dated Progress & Study Log in `04_Logs/<YYYY-MM-DD>.md`. Store Archify HTML and Mermaid diagrams in `05_Diagrams/`.
11. **Cite Verified Primary Sources:** Follow `00_Company_Rules/Playbooks/RESEARCH_PLAYBOOK.md` for all research reports.
12. **Execution Modes (`Active` vs `Auto`):**
    1. **Active Mode (Interactive Co-Dev with Human):**
       - Best for visual taste, `3-Concept UI Gate`, Game Feel / Juice tuning (Human-as-Playtester), and level composition.
       - AI pauses at Design Gates and review checkpoints for human selection.
    2. **Auto Mode (Full Auto / Overnight / `/goal`):**
       - Best for well-scoped features, logic systems, DataStores, tests, and full-auto builds when the user is away.
       - **Mandatory Pre-Auto Checkpoint (NON-NEGOTIABLE):** BEFORE making ANY edit to code, scenes, or UI in `Auto` Mode, create a rollback checkpoint:
         1. Clean Git checkpoint commit on the feature branch (`checkpoint: pre-auto <task>`).
         2. **Unity:** `unity_open_mcp_checkpoint_create`.
         3. **Roblox:** `save_place` in `Roblox_Studio` MCP (plus Git checkpoint on Rojo files).
       - **UI Gate Bypass (`Full Bypass in Auto`):** Skip the interactive 3-Concept human wait; build UI directly using `Art_Direction.md` + `ui-ux-pro-max` + `antislop` (and engine UI rules), then verify via Tier 2.5 Review Agent (`screen_capture` / PlayMode / Playwright).
