# Dove 2.0.1 browser verification — December 14–15, 2026

The candidate starts from main at `faf5a8b115af5ac74cdffe0abb5b39d49998ca79`. The onboarding UI and keyboard regression checks are already in that revision. The browser product, saved work and complete backup remain at version 1.

## Linux source checks — December 15

On Linux with npm 11.19.1, clean installs on Node.js 22.24.0 and 24.22.3 passed all 27 tests, TypeScript, lint and production builds. Vite warned about large client chunks. The locked low-threshold npm audit reported zero vulnerabilities before and after the update.

Patch selection covered direct browser dependencies and active package overrides on their existing major and minor lines. Vite 8.4.3 requires Rolldown 1.4.x and the React plugin requires a newer plugin utility. The lock retains unrelated transitive pins. The runtime notice collector covered 189 installed packages.

The compiled local Worker passed 30 workspace checks in Playwright Chromium 151 and Chrome for Testing 155.0.8059.12. At 1440 and 375 pixels, a missing authorization focused the checkbox, keyboard submission moved focus to the visible upload control, and Tab reached Add document. Chrome also passed 11 native WebMCP checks with its testing flag, including invalid input, reload and isolation from the workspace.

A separate Chrome walkthrough used the [quickstart](../BROWSER-QUICKSTART.md) forms and three fictional TXT files. The two manual decisions fit at 320, 375, 390 and 1440 pixels without horizontal overflow. The downloaded invoice showed the expected recipient, USD 2400.00 and October 7 and November 6 dates. The package fingerprint matched the ZIP, including the same PDF and original source bytes. All five backup file hashes matched. Another profile restored the decisions and identical downloads, required renewed approval and extracted the uploaded PDF. The walkthrough recorded no external or API requests or browser errors.

The fresh candidate ZIP consumer on Node.js 24.19.0 passed the same install, audit, test, type, lint, build, Chrome, native and quickstart checks. Its client assets and Worker bundle matched the Node.js 22 build byte for byte. The Linux provider tests used fixtures.

## Independent Windows checks — December 14

The release owner tested commit `7dde0a2a2a8f4277564f0b863aa43a6bade433cd` after a fresh locked install and local build with Vite 8.4.3. Chrome for Testing 155.0.8059.84 passed all 11 checks in `verify-native.mjs`.

### Device analysis

On an AMD RDNA 3 WebGPU adapter with shader-f16 and no software fallback, `verify-model.mjs` verified source quotes and cancellation for Qwen3 1.7B and 4B. All requests used GET and neither run switched to a fallback. Each model proposed only one requirement. The 1.7B model found the USD 2400 amount and the 4B model found PO-1042. Both missed the separate acceptance requirement.

### Hosted first responses

The owner used fictional documents through the rendered interface and locally compiled Worker for all three live requests. Each result was the first response, without retries.

| Model and sources | Proposals | Verified quotes |
| --- | --- | --- |
| GPT-5.4 with Agreement, Acceptance and Invoice TXT files | 7 received, no conflicts | 13/13 |
| GPT-5.4 with Agreement TXT and a three-page invoice PDF | 7 including 2 conflicts | 14/14 |
| GPT-5.4 mini with the same TXT and PDF | 7 including 2 conflicts | 14/14 |

The matching set covered the purchase order, acceptance, delivery, amount, billing recipient, payment terms and dates. On the conflicting set, both models identified USD 2400 versus USD 2800 and the printed October 25, 2026 due date versus November 1 implied by October 2 plus 30 days. Both cited the agreement and invoice pages 1 and 3 for timing. All 41 quotes matched their original pages after whitespace normalization. Analysis produced no approvals or packages.

The [October v1 checks](v1-2026-10-07.md) recorded a missed date calculation by mini. These examples do not establish general accuracy or completeness. Review every original, add omitted requirements and calculate payment dates manually before approving a package.

## Independent public Site checks

The owner deployed the same `sites/` source to the [existing Dove Site](https://dove-paperwork.alx21.chatgpt.site) without changing D1 or R2. In Chrome 155, the owner verified navigation, Settings, upload focus after creation, three source uploads and two manual reviews. The layout checks covered widths of 320, 375, 390 and 1440 pixels.

The invoice PDF text, ZIP originals, manifest and digest passed inspection before approval. A complete backup restored in an independent profile required renewed approval. Downloads were identical and the reuploaded PDF yielded readable text. The journey made no Dove API calls or requests to external origins. Host CDN verification traffic was allowed. Live provider checks ran only through the local Worker.
