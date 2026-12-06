/**
 * Portable Visual + Accessibility Review Template (Framework-Agnostic)
 *
 * Works with any web project (React, Vue, Svelte, Next.js, static HTML).
 * Requires devDependencies: `playwright-core` and `@axe-core/playwright`.
 *
 * Configure via environment variables or `visual-review.config.json`:
 *   PREVIEW_URL       - Target URL (default: http://127.0.0.1:4173/)
 *   REVIEW_ROUTES     - Comma-separated paths/queries (default: "/")
 *   REVIEW_THEMES     - Comma-separated data-theme values (default: "default")
 *   REVIEW_VIEWPORTS  - JSON array of { name, width, height }
 *   OUT_DIR           - Screenshot/report folder (default: ".visual-review")
 */
import fs from 'node:fs';
import path from 'node:path';
import { chromium } from 'playwright-core';
import AxeBuilder from '@axe-core/playwright';

const ROOT_DIR = process.cwd();
const OUT_DIR = path.resolve(ROOT_DIR, process.env.OUT_DIR || '.visual-review');
const BASE_URL = process.env.PREVIEW_URL || 'http://127.0.0.1:4173/';

const DEFAULT_VIEWPORTS = [
  { name: 'desktop-fhd', width: 1920, height: 1080 },
  { name: 'tablet-landscape', width: 1024, height: 768 },
  { name: 'tablet-portrait', width: 768, height: 1024 },
  { name: 'mobile', width: 375, height: 812 },
];

const VIEWPORTS = process.env.REVIEW_VIEWPORTS
  ? JSON.parse(process.env.REVIEW_VIEWPORTS)
  : DEFAULT_VIEWPORTS;

const ROUTES = (process.env.REVIEW_ROUTES || '/')
  .split(',')
  .map((r) => r.trim())
  .filter(Boolean);

const THEMES = (process.env.REVIEW_THEMES || 'default')
  .split(',')
  .map((t) => t.trim())
  .filter(Boolean);

function findBrowserExecutable() {
  const candidates = [
    process.env.PLAYWRIGHT_CHROME_PATH,
    'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe',
    'C:\\Program Files (x86)\\Google\\Chrome\\Application\\chrome.exe',
    'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe',
    'C:\\Program Files\\Microsoft\\Edge\\Application\\msedge.exe',
    '/usr/bin/google-chrome',
    '/usr/bin/chromium',
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
  ].filter(Boolean);

  for (const exe of candidates) {
    if (fs.existsSync(exe)) return exe;
  }
  throw new Error('No local Chrome/Chromium/Edge binary found. Set PLAYWRIGHT_CHROME_PATH.');
}

async function auditView(page, label) {
  const metrics = await page.evaluate(() => {
    const overflowPx = Math.max(
      0,
      Math.round(document.documentElement.scrollWidth - window.innerWidth),
    );
    const interactive = Array.from(
      document.querySelectorAll('button, a[href], input:not([type="hidden"]), select, textarea'),
    );
    const undersizedControls = [];
    for (const el of interactive) {
      const style = window.getComputedStyle(el);
      if (style.display === 'none' || style.visibility === 'hidden') continue;
      const rect = el.getBoundingClientRect();
      if (rect.width === 0 || rect.height === 0) continue;
      if (rect.height < 40 || rect.width < 40) {
        undersizedControls.push({
          tag: el.tagName.toLowerCase(),
          label: (el.getAttribute('aria-label') || el.textContent || '').trim().slice(0, 40),
          width: Math.round(rect.width),
          height: Math.round(rect.height),
        });
      }
    }
    const brokenImages = Array.from(document.querySelectorAll('img')).filter(
      (img) => !img.complete || img.naturalWidth === 0,
    ).length;

    return {
      innerWidth: window.innerWidth,
      innerHeight: window.innerHeight,
      overflowPx,
      undersizedControls,
      brokenImages,
    };
  });

  const axe = await new AxeBuilder({ page }).analyze();
  const axeViolations = axe.violations.map((v) => ({
    id: v.id,
    impact: v.impact,
    help: v.help,
    nodes: v.nodes.length,
  }));

  const safeName = label.replace(/[^a-z0-9-_]+/gi, '-').replace(/^-|-$/g, '');
  const screenshot = path.join(OUT_DIR, `${safeName}.png`);
  await page.screenshot({ path: screenshot, fullPage: true });
  return { name: safeName, screenshot, ...metrics, axeViolations };
}

async function main() {
  fs.mkdirSync(OUT_DIR, { recursive: true });
  const browserPath = findBrowserExecutable();
  const browser = await chromium.launch({ executablePath: browserPath, headless: true });

  const consoleErrors = [];
  const pageErrors = [];
  const shots = [];

  try {
    const context = await browser.newContext({
      viewport: { width: VIEWPORTS[0].width, height: VIEWPORTS[0].height },
    });
    const page = await context.newPage();

    page.on('console', (msg) => {
      if (msg.type() === 'error') consoleErrors.push(msg.text());
    });
    page.on('pageerror', (err) => pageErrors.push(err.message));

    for (const theme of THEMES) {
      for (const route of ROUTES) {
        const targetUrl = new URL(route, BASE_URL).toString();
        await page.goto(targetUrl, { waitUntil: 'networkidle' });
        if (theme !== 'default') {
          await page.evaluate((t) => {
            document.documentElement.setAttribute('data-theme', t);
          }, theme);
        }
        for (const vp of VIEWPORTS) {
          await page.setViewportSize({ width: vp.width, height: vp.height });
          await page.waitForTimeout(150);
          const routeTag = route === '/' ? 'home' : route.replace(/[^a-z0-9]+/gi, '-');
          shots.push(await auditView(page, `${theme}-${routeTag}-${vp.name}`));
        }
      }
    }

    const report = {
      checkedAt: new Date().toISOString(),
      baseUrl: BASE_URL,
      consoleErrors,
      pageErrors,
      hasOverflow: shots.some((s) => s.overflowPx > 0),
      totalUndersizedControls: shots.reduce((sum, s) => sum + s.undersizedControls.length, 0),
      totalAxeViolations: shots.reduce((sum, s) => sum + s.axeViolations.length, 0),
      shots,
    };

    fs.writeFileSync(path.join(OUT_DIR, 'report.json'), JSON.stringify(report, null, 2), 'utf-8');
    console.log(
      JSON.stringify(
        {
          ok: true,
          shots: shots.length,
          consoleErrors: consoleErrors.length,
          pageErrors: pageErrors.length,
          hasOverflow: report.hasOverflow,
          totalUndersizedControls: report.totalUndersizedControls,
          totalAxeViolations: report.totalAxeViolations,
        },
        null,
        2,
      ),
    );
  } finally {
    await browser.close();
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
