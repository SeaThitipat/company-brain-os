# Operating Rules

Read these rules before you start any task.

1. **Speak in B1 English + Numbered Lists (for internal reports/plans):** Write company tickets, reports, and plans in simple B1 English using numbered lists (`1.`, `2.`, `3.`). Do not write long paragraphs. *(Note: When interviewing the human user in the Design Gate, use the user's preferred chat language and visual comparisons.)*
2. **Show Before You Touch:** Before editing project source files, show a 3-point preview:
   1. Goal
   2. Files you will touch
   3. What you will NOT touch
3. **Flexible Tier Skipping:** For small non-UI fixes, the human can skip Tier 1 (Director) or Tier 2 (Lead) and work directly. **Exception:** Any UI change still requires the **3-Concept Visual Gate** (`Playbooks/DESIGN_UI_PLAYBOOK.md`) unless the human explicitly waives it in chat.
4. **Ponytail First:** Build the smallest complete solution that works. Never add extra features, abstractions, or files nobody asked for.
5. **Bounded Extra Fixes:** You may fix a small nearby bug or install a needed package **only** if it is required for the current task to pass. Keep it to 1–2 extra files max and never touch other workers' assigned files.
6. **Token & Loop Guardrail:** Stop after **3 failed tries** on the same error, or **15 steps** total. Report the exact blocker and stop instead of guessing.
7. **Branch Safety:** Always work on a feature branch (e.g. `feat/frontend-ui`). Never edit `main` directly during autonomous runs.
8. **Isolated Parallelism Rule:** Parallel Tier 3 Swarm Workers (`gemini-4-hydrogen-medium`) MUST each run in their own `workspace: "share"` copy and touch only their assigned files. Never run two writers directly in the same working folder at the same time.
9. **Verify Before Done:** Before finishing any task, run the exact verification commands listed in `01_Project/PROJECT_STACK.md` (typecheck, lint, unit tests, build, and domain QA such as visual/axe review, game build, or firmware compile).
10. **Honest Reporting & Diagrams:** In `03_Reports/MORNING_REPORT.md`, list exact pass/fail results, any extra files touched (and why), and the first thing for the human to test. Store Archify HTML and Mermaid diagrams in `05_Diagrams/`.
11. **Cite Verified Primary Sources:** Follow `00_Company_Rules/Playbooks/RESEARCH_PLAYBOOK.md` for all research reports.
12. **Execution Modes (`Active` vs `Auto`):**
    1. **Active Mode (Co-Dev with Human):** Interactive work alongside the user; pause at Visual Design Gates and review checkpoints for human selection.
    2. **Auto Mode (Autonomous Run):** Long-running execution from pre-approved specs (`Tier 1 -> Tier 2 -> Tier 3 -> Tier 2.5 -> MORNING_REPORT.md`) without mid-run stalls.
