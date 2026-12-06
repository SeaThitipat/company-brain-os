# Project Stack & Verification Adapter

> Fill this single file per project so `00_Company_Rules/` stays 100% project-agnostic.

## 1. Runtime & Framework
- **Domain:** `<Web | Game | Hardware/MCU | CLI | Research>`
- **Primary Stack:** `<e.g. React 19 + TypeScript + Vite | Vue 3 | SvelteKit | Unity 6 | ESP-IDF>`
- **Styling Layer (if UI):** `<e.g. CSS Modules + tokens.css | Vanilla CSS + tokens.css | Tailwind v4 @theme | Styled-Components>`
- **UI Primitives (if UI):** `<e.g. Radix UI | React Aria | Reka UI | Bits UI | Native HTML>`
- **Token Entry Point (if UI):** `<e.g. src/styles/tokens.css or src/index.css>`

## 2. Verification Commands
- **Typecheck / Compile:** `<e.g. npm run typecheck | pio run | dotnet build | N/A>`
- **Lint:** `<e.g. npm run lint | N/A>`
- **Tests:** `<e.g. npm test | N/A>`
- **Build:** `<e.g. npm run build | N/A>`
- **Visual / Domain QA:** `<e.g. npm run review:visual | Unity Test Runner | Serial HIL check | N/A>`

## 3. Visual QA Config (If Web / App UI)
- **Preview URL:** `<e.g. http://127.0.0.1:4173/>`
- **Viewports:** `1920x1080`, `1024x768`, `768x1024`, `375x812`
- **Routes to Audit:** `<e.g. /, /dashboard, /settings>`
- **Theme / Feeling Modes to Test:** `<e.g. data-theme="default", data-theme="dark">`
