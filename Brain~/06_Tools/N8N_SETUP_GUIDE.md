# Step-by-Step Setup Guide: Discord, n8n, and Flowchart Studio

Follow these steps in order. Each step takes 1 to 2 minutes.

---

## Part 1: Get Your Discord Webhook URL
1. Open **Discord** and go to the server where you want morning reports.
2. Right-click the channel (for example `#dev-logs`) and click **Edit Channel**.
3. Click **Integrations** on the left menu.
4. Click **Webhooks** -> **New Webhook** (or **Create Webhook**).
5. Give it a name (for example `Morning Studio Bot`), then click **Copy Webhook URL**.
6. Keep this URL copied—you will paste it in Part 2.

---

## Part 2: Set Up & Test Workflow 1 (9:00 AM Reporter)
1. Open your browser and go to: `http://localhost:5678`
   *(If this is your first time opening n8n, create your local owner account—email/password stay only on your PC.)*
2. Click **Workflows** on the left sidebar and open **9AM Morning Reporter + Brain Scribe**.
3. Double-click the node named **Send to Discord (Placeholder)**.
4. Find the **URL** field, delete the placeholder text, and paste your real **Discord Webhook URL** from Part 1.
5. Click **Back to canvas** (top-left). Your draft auto-saves in n8n v2.
6. Click **Execute workflow** at the bottom to test it right now using the sample `Brain~/03_Reports/MORNING_REPORT.md`.
7. Check two places to confirm it worked:
   1. Your **Discord** channel should receive a numbered summary message.
   2. A new file `Brain~/04_Logs/2026-12-05.md` should appear on your PC.
8. Click **Publish** in the top-right corner (or press `Shift + P`) so it runs automatically every morning at `09:00`.

---

## Part 3: Turn On Workflow 2 (Flowchart Generator)
1. In n8n (`http://localhost:5678`), go back to **Workflows**.
2. Open **Portfolio Flowchart Generator (Mermaid)**.
3. Click **Publish** in the top-right corner (or press `Shift + P`).
   *(Important: Leave the workflow published so the local web app can call it anytime. To turn it off later, click the `...` menu -> **Unpublish**.)*

---

## Part 4: Test Flowchart Studio in Your Browser
1. Open `Brain~/06_Tools/flowchart-studio.html` in Chrome or Edge (double-click the file in File Explorer).
2. In **Diagram Description**, type something short, like:
   `User logs in -> Backend checks token -> Frontend loads dashboard`
3. Keep **Webhook URL** as `http://localhost:5678/webhook/generate-flowchart`.
4. Click **Generate Flowchart** and wait ~5–15 seconds for local `qwen3.5:4b` to load, generate, and unload.
5. Confirm three things:
   1. The flowchart preview renders on the right side.
   2. A green badge shows `Saved: Brain~/05_Diagrams/...md` (and that `.md` file appears on your PC).
   3. Click **Export SVG** or **Export PNG** to download your diagram image.

---

## Troubleshooting (If Something Fails)
1. **Webhook request failed / CORS error:** Make sure **Portfolio Flowchart Generator (Mermaid)** is **Published** in `http://localhost:5678` (click **Publish** or press `Shift + P`).
2. **Ollama error inside n8n:** Make sure **Ollama** is running in your Windows system tray and `qwen3.5:4b` is installed (`ollama list`).
3. **Discord node error:** Double-check that your Webhook URL starts with `https://discord.com/api/webhooks/` and has no extra spaces.
