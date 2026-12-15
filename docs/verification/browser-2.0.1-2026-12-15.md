# Dove 2.0.1 browser candidate — December 15, 2026

The candidate starts from main at `faf5a8b115af5ac74cdffe0abb5b39d49998ca79`. The onboarding UI and keyboard regression checks are already in that revision. The browser product, saved work and complete backup remain at version 1.

## Local source checks

On Linux with npm 11.19.1, clean installs on Node.js 22.24.0 and 24.22.3 passed all 27 tests, TypeScript, lint and production builds. Vite warned about large client chunks. The locked low-threshold npm audit reported zero vulnerabilities before and after the update.

Patch selection covered direct browser dependencies and active package overrides on their existing major and minor lines. Vite 8.4.3 requires Rolldown 1.4.x and the React plugin requires a newer plugin utility. The lock retains unrelated transitive pins. The runtime notice collector covered 189 installed packages.

The compiled local Worker passed 30 workspace checks in Playwright Chromium 151 and Chrome for Testing 155.0.8059.12. At 1440 and 375 pixels, a missing authorization focused the checkbox, keyboard submission moved focus to the visible upload control, and Tab reached Add document. Chrome also passed 11 native WebMCP checks with its testing flag, including invalid input, reload and isolation from the workspace.

A separate Chrome walkthrough used the [quickstart](../BROWSER-QUICKSTART.md) forms and three fictional TXT files. The two manual decisions fit at 320, 375, 390 and 1440 pixels without horizontal overflow. The downloaded invoice showed the expected recipient, USD 2400.00 and October 7 and November 6 dates. The package fingerprint matched the ZIP, including the same PDF and original source bytes. All five backup file hashes matched. Another profile restored the decisions and identical downloads, required renewed approval and extracted the uploaded PDF. The walkthrough recorded no external or API requests or browser errors.

## Remaining acceptance

Provider tests used fixtures. Real WebGPU runs for both Qwen models, hosted first responses and verification of the exact deployed Site remain separate [release checks](../RELEASE-CHECKLIST.md). This record covers local browser source checks only. The separate Python sample was neither started nor deployed.
