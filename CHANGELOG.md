# Changelog

## 2.0.4

- Compare missing and conflicting invoice evidence in the practice workspace.

## 2.0.3

Invoice evidence checks now recognize negative amounts with a leading currency code and reject them as support for a positive amount.

## 2.0.2

Dove checks invoice totals against complete amounts in the selected quotes. It accepts `Amount,2,400.00,USD` and rejects `PO-1042`, malformed digit grouping, signed negatives and partial decimal matches. Include the full amount and its surrounding context when selecting evidence. Saved work and backups retain format 1.

## 2.0.1

Start a fictional sample job with the billing details from the included agreement, or start with a blank form. Both paths require you to verify the billing contact. If you skip that step, Dove focuses the checkbox and explains what to do. After creation, the PDF or TXT upload receives focus and scrolls into view on narrow screens.

Browser v1 keeps the existing saved-work and backup formats. This source release updates browser dependencies, including fflate 0.8.4 for ZIP handling and Vite 8.4.3 with Rolldown 1.4.0 for builds. The separate sample retains the fresh-only PostgreSQL 18 installation boundary introduced in 2.0.0.

[Browser verification](https://github.com/agammann/dove/blob/v2.0.1/docs/verification/browser-2.0.1-2026-12-15.md) covered the public Site walkthrough, package downloads and recovery in a separate profile. In local tests with fictional documents, all 41 quotes from three hosted first responses matched their sources. Both device models missed the acceptance requirement. Check the originals for omissions and calculate payment dates manually before approval.

## 2.0.0

The complete source delivery now includes the guarded, fresh-only PostgreSQL 18 Python sample, Python 3.15 Docker runtime and existing TypeScript 7 frontend work. This is a breaking installation change from the PostgreSQL 17 sample in 1.0.0. Existing databases and matching object stores must be preserved under their previous checkout pending a separately reviewed migration; initialization is not a migration. The exact release commit now requires the existing synthetic PostgreSQL upgrade/rollback rehearsal as well as fresh-install and credential guards before publication.

Browser product, saved-work and backup formats remain version 1. Restoring a backup now immediately refreshes every field in the open Settings form, preventing a subsequent save from overwriting restored business details with stale input. A real-browser regression reproduces the prior failure and verifies the restored fields and immediate save preserve settings, work, files and renewed approval requirements. No document, approval, provider, storage, model or landing-tool rules change. Apply the Vite 8.3.7/Rolldown 1.2.19 and separate frontend Vite 6.4.6 development-server patches for GHSA-p4f5-76q4-ffq7. Locked audits reported zero before those patches; the maintainer advisory independently establishes the affected versions, specifically when the development server is exposed to a network. The default scripts bind loopback; this is not a claim of deployed Worker compromise.

Clarify each frontend's supported Node ranges, correct current sample labels and documentation punctuation, and distinguish optional visitor-funded browser analysis from the separate Python providers. Preserve historical verification and the immutable 1.0.0 release.

## 1.0.0

Dove v1 defines a single-device browser product with source-linked document review, human decisions, invoice and package downloads, exact version approval and complete backup restoration. Added a model-free fictional quickstart, MIT license, upgrade/recovery guide and source-release packaging.

Applied available sharp and source-map-js dependency patches while retaining the existing saved-work and backup formats. Native landing-tool checks run against genuine browser APIs; device downloads/generation and hosted first responses are recorded separately. GPT-5.4 remains the hosted default. The lower-cost mini option now reminds visitors to calculate payment dates manually after a checked response omitted the implied date.

The separately runnable Python example retains simulated adapters by default. No automatic synchronization, email delivery, payment tracking, OCR or accounting integration is added.
