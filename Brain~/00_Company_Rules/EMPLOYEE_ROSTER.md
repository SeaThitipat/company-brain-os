# Active Employee Roster

Swap any tool or model below without changing any role SOP or folder path.

| Seat | Responsibility | Current Employee (Tool + Model) |
| :--- | :--- | :--- |
| **Tier 1: Director** | Roadmap, feature selection, department assignment | Antigravity IDE (`Gemini 4 Neon (Medium)` / `gemini-4-neon-medium`) |
| **Tier 2: Department Lead** | Inspects project read-only, runs Interactive **3-Concept Design Gate** (for UI tasks), splits `02_Tasks/CURRENT_TASK.md` into parallel slices, coordinates Swarm & verifies | Antigravity IDE (`Gemini 4 Hydrogen (High)` / `gemini-4-hydrogen-high`) |
| **Tier 2.5: Review Agent** | Read-only multi-domain QA gate (`REVIEWER_ROLE.md`): runs domain checks (Web UI PNGs + `antislop` + Axe, Game checks, MCU/Hardware checks, or Backend tests) | Antigravity Subagent (`Gemini 4 Hydrogen (High)` + `REVIEWER_ROLE.md` + `read_file` Vision) |
| **Tier 3: Workers (Parallel Swarm)** | Executes assigned slice in `workspace: "share"`, runs slice checks, reports back to Coordinator | Antigravity Swarm (`Gemini 4 Hydrogen (Medium)` / `gemini-4-hydrogen-medium`) |
| **Tier 4: Scribe & Visualizer** | 9:00 AM Discord report, daily log, portfolio flowcharts | Docker n8n + OpenAI-Compatible Slot (Ollama `qwen3.5:4b`, on-demand `keep_alive: 0`) |

> **Swapping Employees:** Update this table and prompt the new tool/worker: *"Read `Brain~/AGENTS.md` and take the [Role] seat."*
