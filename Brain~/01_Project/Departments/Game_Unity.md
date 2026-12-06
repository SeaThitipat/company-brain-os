# Department: Unity Game Engineering (`Game_Unity`)

> Governed by `00_Company_Rules/Playbooks/GAME_UNITY_PLAYBOOK.md` and `01_Project/Departments/Art_Direction.md`.

## 1. Selected Architecture & Build Profile
- **Architecture Mode:** `<Indie | Jam>`
  - `Indie`: 3-Layer (`Core` Pure C# + `Data` ScriptableObjects + `Runtime` Thin MonoBehaviours) + `.asmdef` + EditMode/PlayMode Tests
  - `Jam`: Lightweight MonoBehaviour-First (1–3 day rapid prototype) + `unity-open-mcp` compile & playtest gate
- **Unity Version & Render Pipeline:** `<e.g. Unity 6000.x | URP 2D | URP 3D>`
- **UI Framework:** `<uGUI (Canvas + TextMeshPro) | UI Toolkit>`
- **Input Package:** `<New Input System | Legacy Input>`

## 2. Folder & Assembly Map (`Assets/_Game/`)
- `Assets/_Game/Core/` (`Game.Core.asmdef` in `Indie` mode — pure C#, zero `MonoBehaviour`)
- `Assets/_Game/Data/` (ScriptableObject configs & event channels)
- `Assets/_Game/Runtime/` (`Game.Runtime.asmdef` — thin MonoBehaviours, pooling, VFX/physics)
- `Assets/_Game/UI/` (`Game.UI.asmdef` — HUD/menus; must pass 3-Concept Visual Gate)
- `Assets/_Game/Tests/Editor/` & `Assets/_Game/Tests/PlayMode/`

## 3. `unity-open-mcp` Verification Targets
1. **Compile Gate:** `unity_open_mcp_compile_check` (`0` errors, `0` critical warnings)
2. **Test Gate:** EditMode / PlayMode NUnit tests via `unity_senses_run_tests` (one run at a time)
3. **Playtest & Regression Gate:** `unity_open_mcp_regression_check` + PlayMode execution via `unity-open-mcp`
