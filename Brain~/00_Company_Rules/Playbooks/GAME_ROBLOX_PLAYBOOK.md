# Playbook: Roblox Game Engineering (`Game_Roblox`)

> Grounded in Official Roblox Creator Documentation (`create.roblox.com`) and integrated with **Rojo** + **`Roblox_Studio` MCP**.
> For Unreal Engine projects: reserved for a future `GAME_UNREAL_PLAYBOOK.md`.

---

## 1. Mandatory Toolchain Split (`Rojo` + `Roblox_Studio` MCP)
1. **Mandatory Rojo Source of Truth (Luau Code):**
   - All `.luau` scripts MUST live on disk under a **Rojo** project (`default.project.json`, e.g., `src/server/`, `src/client/`, `src/shared/`), managed with Git and optional **Wally** packages (`wally.toml`).
   - If a new Roblox project does not yet have Rojo configured, set up `default.project.json` and Rojo sync FIRST before writing gameplay code.
   - Enables parallel Tier 3 Swarm execution (`workspace: "share"`) without merge conflicts.
2. **`Roblox_Studio` MCP Role (Test, Inspect & 3D Scene Only):**
   - Use `Roblox_Studio` MCP tools ONLY for:
     - **Playtesting & Console QA:** `start_stop_play`, `get_console_output`, `user_keyboard_input`, `user_mouse_input`.
     - **Visual & Tree Inspection:** `screen_capture`, `video_capture`, `search_game_tree`, `inspect_instance`, `get_studio_state`.
     - **3D Scene & Model Work:** `generate_mesh`, `generate_procedural_model`, `generate_scene`, `generate_material`, `generate_texture`, `insert_asset`, `auto_setup_avatar`.
   - **Strict Rule:** Do NOT edit Luau scripts inside Studio out-of-sync with Rojo files on disk.

---

## 2. Client-Server Security Model (Server-Authoritative)
1. **Never Trust the Client:** Clients can spoof or spam any `RemoteEvent` / `RemoteFunction`.
2. **Mandatory Server Validation:** Every `RemoteEvent.OnServerEvent` and `RemoteFunction.OnServerInvoke` MUST validate on the server:
   - Argument types (`typeof(x) == ...`), string length caps, and `NaN` / `math.huge` / finite bounds on numbers (`x == x and math.abs(x) < ...`).
   - Context & permissions: player distance to target, inventory/currency balance, cooldowns/rate limits, and current match/round state.
3. **FilteringEnabled Respect:** Keep authoritative state (currency, health, cooldowns, round timers, damage calculation) on the server; replicate only needed presentation state to clients.

---

## 3. Luau Strict Typing & Service Boundaries
1. **Strict Mode Everywhere:** Start every script and module with `--!strict` on line 1.
2. **Explicit Types:** Define `type` / `export type` contracts in `ReplicatedStorage` for shared payloads and state; avoid casting to `any` unless wrapping untyped legacy APIs.
3. **Service Structure:**
   - `ServerScriptService/` — Authoritative game loops, combat/economy handlers, DataStore persistence.
   - `ReplicatedStorage/` — Shared `ModuleScript` types/constants/configs, `RemoteEvent`/`RemoteFunction` definitions, pure helper functions.
   - `StarterPlayerScripts/` (or `StarterGui/` controllers) — Input, camera, local prediction, UI/HUD, client VFX/audio.
4. **Modern Task & Cleanup Hygiene:**
   - Use `task.wait`, `task.spawn`, `task.defer`, `task.delay` (never legacy `wait()`, `spawn()`, `delay()`).
   - Disconnect `RBXScriptConnection`s and clean up temporary instances on `Destroying` / player leave (Trove/Janitor pattern) to prevent memory leaks.

---

## 4. DataStore & Persistence Rules
1. **Minimal Unified Stores:** Group player data into one primary store (e.g., `"PlayerData"`) instead of creating one DataStore per stat, keeping payloads well under the 4 MB key limit.
2. **Stable Keys:** Key records by `"User_" .. tostring(player.UserId)` (never mutable usernames/display names).
3. **Concurrency & Retries:** Use `UpdateAsync()` (not blind `SetAsync()`) with session-locking/version checks, wrapped in `pcall()` with exponential backoff retries, plus safe `BindToClose()` flush on server shutdown.

---

## 5. Roblox Game UI / HUD Gate (`GuiObject`)
1. **`Active` vs `Auto` UI Rule:**
   - **`Active` Mode:** Follow `Art_Direction.md` and run the **3-Concept Visual Gate** (3 PNG concepts + non-designer visual questions) for all UI/HUD changes (Main Menu, HUD, Inventory, Shop).
   - **`Auto` Mode (`Full Bypass in Auto`):** Create the Pre-Auto Checkpoint first, then implement UI directly using `Art_Direction.md` + `antislop` clarity/contrast principles and verify via `screen_capture`.
2. **Roblox-Specific UI Rules (Instead of Web HTML/CSS):**
   - Use responsive `Scale` sizing/positioning + `UIAspectRatioConstraint` / `UISizeConstraint` so layouts hold across `16:9` Desktop, Tablet, and Mobile touchscreens.
   - Respect `ScreenGui.IgnoreGuiInset` / topbar & mobile thumb safe areas; keep HUD unobtrusive during core gameplay.
   - Enforce readable contrast, clear focus/selection feedback (for Gamepad/Mouse/Touch), and zero AI slop (no cluttered glow/cards everywhere).
   - Verify live inside Studio via `start_stop_play` + `screen_capture` across desktop and mobile device emulation.

---

## 6. `Active` vs `Auto` Execution Pace (Roblox)
1. **`Active` Mode (Co-Dev with Human):**
   - Use for **3-Concept UI Gate**, **Game Feel / Juice tuning** (movement speed, jump arc, combat feedback), and **3D level composition**.
   - Loop: edit Rojo script / Studio scene -> `start_stop_play` -> human playtests & tunes live.
2. **`Auto` Mode (Full Auto / Overnight):**
   - **Mandatory Pre-Auto Checkpoint FIRST:** Create a Git commit checkpoint on Rojo files AND call `save_place` in `Roblox_Studio` MCP before any Auto edits.
   - **Parallel Code, Serial Studio:** Tier 3 Swarm (`workspace: "share"`) may edit separate `.luau` files in Rojo; Tier 2 Lead runs **serial** `Roblox_Studio` MCP (`start_stop_play`, `get_console_output`, `screen_capture`, 3D scene edits) one session at a time.
   - Stop on 3 failed retries / 15 steps and log the checkpoint ref + `First Thing for Human to Playtest` in `MORNING_REPORT.md`.
