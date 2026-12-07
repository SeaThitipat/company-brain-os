# Playbook: Unity Game Engineering (`Game_Unity`)

> Grounded in Official Unity Documentation (`docs.unity3d.com`) and integrated with **`unity-open-mcp`**.
> Supports **two selectable modes** per project (`Indie` vs `Jam`), configured in `01_Project/Departments/Game_Unity.md`.

---

## 1. Selectable Architecture Modes

### Mode A: `Indie` (Structured 3-Layer + `.asmdef` — Medium / Full Indie Games)
1. **Decoupled 3-Layer C# Architecture:**
   - **Plain C# Core (`Core/`):** Pure game rules, math, state machines, and progression logic with **zero `MonoBehaviour` inheritance**. Must be unit-testable in fast **EditMode NUnit tests**.
   - **ScriptableObjects (`Data/`):** Immutable/shared config assets, item/enemy stats, and cross-scene event channels to eliminate fragile scene-to-scene or prefab-to-prefab coupling.
   - **Thin `MonoBehaviour` (`Runtime/`):** Engine lifecycle glue (`Awake`, `OnEnable`, `Update`, `FixedUpdate`, Physics, Animator, VFX/Audio) delegating logic to Plain C# Core.
2. **Assembly Definitions (`.asmdef`):**
   - Split assemblies (e.g., `Game.Core`, `Game.Runtime`, `Game.UI`, `Game.Editor`, `Game.Tests.EditMode`, `Game.Tests.PlayMode`) to keep domain reloads fast and enforce clean one-way dependencies (`UI -> Runtime -> Core`, never reverse).
3. **Automated Tests:** Add focused **EditMode** NUnit tests for `Core/` systems and **PlayMode** tests for critical multi-frame gameplay flows.

### Mode B: `Jam` (Lightweight MonoBehaviour-First — 1–3 Day Prototypes / Game Jams)
1. Write direct, clean, well-named `MonoBehaviour` components without mandatory `.asmdef` splits or Pure C# extraction overhead when speed is critical.
2. Still keep serialized config fields cleanly grouped (`[Header(...)]`, `[SerializeField]`), validate Nulls safely, and keep `unity-open-mcp` compile & playtest checks active so the build never breaks before submission.

### Future Scale-Up Notes (Optional — Do NOT Enable by Default)
- For large multi-year / studio-scale Unity projects later, `Indie` mode can optionally adopt a DI container (`VContainer` / `Zenject`), `Addressables` for memory-budgeted streaming, and `UniTask` for zero-alloc async workflows.

---

## 2. Hot-Path Performance & Memory Hygiene (Both Modes)
1. **Zero-GC in `Update` / `FixedUpdate`:**
   - Do NOT allocate heap objects, use LINQ (`.Where()`, `.Select()`), allocate closures/lambdas, or trigger value-type boxing inside per-frame loops.
2. **Cache References:** Cache `GetComponent<T>()`, `Camera.main`, and `WaitForSeconds` in `Awake`/`Start` (never per-frame `Find*` or repeated `GetComponent`).
3. **Object Pooling:** Reuse frequently spawned projectiles, enemies, hit numbers, and VFX instead of repeated `Instantiate()` / `Destroy()`.
4. **Input & Lifecycle Safety:** Always pair event subscriptions in `OnEnable()` with unsubscriptions in `OnDisable()` to prevent memory leaks and missing-reference exceptions on scene unload.

---

## 3. `unity-open-mcp` Verification, Safe Mutation & Playtest Workflow
1. **Reflect Before Writing C# (No Hallucinated APIs):**
   - Call `unity_open_mcp_manage_tools(action="activate_for", intent="...")` or `unity_open_mcp_capabilities`.
   - Run `search_assets` -> `unity_open_mcp_find_members` -> `type_schema` against the *actual* installed Unity version and packages (URP/HDRP, Input System, Cinemachine, NavMesh, shaders) before writing C#.
2. **Safe Scene & Asset Edits (`Mutate -> Gate -> Fix`):**
   - Prefer typed MCP edits; **never manually edit open/dirty `.unity` or `.prefab` YAML** on disk while the Unity Editor is open.
   - Provide non-empty `paths_hint` on mutating calls; read inline `logs[]` and `gate.delta` immediately.
   - If the bridge reports `bridge_offline` or `bridge_compile_failed`, call `unity_open_mcp_read_compile_errors` (works offline via `Editor.log`).
   - Run `unity_open_mcp_apply_fix` with `dry_run: true` before applying automated fixes.
3. **Compile, Playtest & Test Execution:**
   - Run `unity_open_mcp_compile_check` and `unity_open_mcp_regression_check` before marking any slice `DONE`.
   - Use `unity_open_mcp_execute_menu`, `unity_open_mcp_invoke_method`, `unity_open_mcp_execute_csharp`, and `unity_senses_pull_events` (and `unity_senses_run_tests`) for live Playtest & EditMode/PlayMode test verification.
   - **Concurrency Rule:** Run **one** test/playtest session at a time; never launch a second Unity Editor instance for the same project (Unity enforces a per-project lock).

---

## 4. Unity Game UI / HUD Gate (`uGUI` / `UI Toolkit`)
1. **`Active` vs `Auto` UI Rule:**
   - **`Active` Mode:** Follow `Art_Direction.md` and pass the **3-Concept Visual Gate** (3 PNG concepts + non-designer visual questions) before implementing menus, HUDs, inventory screens, or dialogue overlays.
   - **`Auto` Mode (`Full Bypass in Auto`):** Create the Pre-Auto Checkpoint first, then implement UI directly using `Art_Direction.md` + `antislop` clarity/contrast principles and verify in PlayMode.
2. **Unity-Specific UI Rules (Instead of Web HTML/CSS):**
   - Configure `CanvasScaler` (`Scale With Screen Size`) or responsive `UI Toolkit` USS flex/grid rules plus Safe Area handling across `16:9` Desktop and target mobile ratios.
   - Ensure crisp text legibility (TextMeshPro / USS font scaling), clear keyboard/gamepad/pointer focus states, and zero AI slop clutter.
   - Verify live in PlayMode via `unity-open-mcp` playtest & visual capture.

---

## 5. `Active` vs `Auto` Execution Pace (Unity)
1. **`Active` Mode (Co-Dev with Human):**
   - Use for **3-Concept UI Gate**, **Game Feel / Juice tuning** (physics feel, camera damping, combat pacing), and **Scene/Level composition**.
   - Loop: AI tunes C#/ScriptableObjects via `unity-open-mcp` -> PlayMode test -> human playtests & refines live.
2. **`Auto` Mode (Full Auto / Overnight):**
   - **Mandatory Pre-Auto Checkpoint FIRST:** Create a Git commit checkpoint AND call `unity_open_mcp_checkpoint_create` before any Auto edits.
   - **Parallel Code, Serial Editor:** In `Indie` mode, Tier 3 Swarm (`workspace: "share"`) may edit separate `Core/` Pure C# & EditMode test files; Tier 2 Lead merges and runs **serial** `unity-open-mcp` (`compile_check`, scene/prefab/UI mutations with `paths_hint`, `unity_senses_run_tests`, `regression_check`) on the single Unity Editor instance.
   - Stop on 3 failed retries / 15 steps and log the checkpoint ref + `First Thing for Human to Playtest` in `MORNING_REPORT.md`.
