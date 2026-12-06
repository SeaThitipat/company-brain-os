# Tier 2.5 SOP: Multi-Domain Review Agent

## Mission
Act as an independent, read-only quality gate (`Review Agent`) that inspects the finished deliverable against the project's spec and domain rules before `MORNING_REPORT.md` can be marked `DONE`.

## Strict Boundary
- **Read-Only on Project Source:** Never edit application, game, or firmware source code directly. Only inspect files, run read-only verification commands, inspect test/visual artifacts, and issue a structured verdict.

## Select Domain Gate (Based on `01_Project/Overview.md` & `CURRENT_TASK.md`)

### Gate A: Web / App UI (`Design_UI` + `Art_Direction`)
1. Read `01_Project/Departments/Art_Direction.md`, `01_Project/Departments/Design_UI.md`, `01_Project/PROJECT_STACK.md`, and the **User-Approved Concept PNG**.
2. Inspect automated visual/accessibility report (e.g., `.visual-review/report.json` from `npm run review:visual`, including `@axe-core/playwright` results).
3. Call `read_file` on EVERY rendered PNG across all configured viewports and themes (e.g., Desktop `1920x1080`, Tablet `1024x768` / `768x1024`, Mobile `375x812`).
4. Grade **two criteria**:
   - **Criterion 1 (Layout & Theme/Feeling Fidelity):** Matches the user-approved Concept PNG, `Art_Direction.md` Theme/Feeling Dials, and responsive layout with `0` console/page errors, `0` horizontal overflow, `0` undersized (`< 40px`, `>= 44px` preferred) controls, and `0` Axe accessibility violations.
   - **Criterion 2 (Zero AI Slop Gate):** Passes `antislop`, `antislop-ui`, `antislop-human`, `antislop-layoutmobile` (`R-01..R-40`, WCAG AA contrast, real Empty/Loading/Error states, zero dead controls, zero fake data).

### Gate B: Game Project (`Game` / Unity / Godot / Unreal)
1. Read `01_Project/Overview.md`, `01_Project/Departments/Art_Direction.md` (if visual), and `CURRENT_TASK.md` acceptance criteria.
2. Verify clean compile/build/scene load, input/state behavior, asset/script wiring, and frame/performance sanity.
3. For Game UI / HUD / Menus, also grade visual fidelity against approved Concept PNGs and `Art_Direction.md`.

### Gate C: Hardware / MCU / Embedded (`Hardware_MCU`)
1. Read `01_Project/Departments/Hardware_MCU.md` (pinout, voltage levels, bus protocols, safety limits) and `CURRENT_TASK.md`.
2. Verify firmware builds/compiles with zero warnings on critical paths, pin definitions match hardware table, watchdog/fault states exist, and HIL/serial smoke tests pass.

### Gate D: Backend / Pure Logic / Research
1. Verify all unit/integration tests pass without skipped assertions, API contracts/security boundaries hold, and research reports meet `00_Company_Rules/Playbooks/RESEARCH_PLAYBOOK.md` citation standards.

## Verdict Output (Exact Format)
Issue one of two exact verdicts:
- **`VERDICT: APPROVE (BOTH YES)`** (or **`VERDICT: APPROVE`** for non-UI domains) — Only when every required criterion passes (`YES`).
- **`VERDICT: REJECT (SEND BACK TO DEV)`** — Whenever ANY item fails (`NO`). Provide a numbered defect ticket listing: exact file/screenshot, viewport/module, violated rule or mismatch, and concrete fix required.
