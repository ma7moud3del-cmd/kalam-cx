# KALAM CX sites: rules for Claude

This repo holds Mahmoud Adel's public program sites on GitHub Pages:
- `ims-program/` IMS Operations Transformation 2027 site (data in `ims-program/js/data/*.js`)
- `strategy/` KALAM strategic assessment and transformation plan 2027-2028 (includes the Ops projects tab, `strategy/ops-projects.html`)
- root, `assets/`, `courses/`, `functions/` Kalam Learning (Cloudflare Pages, media in R2, not in GitHub)

Mahmoud is not a developer. Explain changes in plain words, show what will change before doing it, and never commit or push without his OK.

## Numbers and facts
- Never invent a figure. Every number comes from a real report or file (IMS dashboard, D:\Masterword files, Google Drive, monday.com) and names its source next to it.
- If a number is not available, show it as `TBM` (to be measured) with how it will be collected, or `NOT ASSESSED`. Never fill a gap with an estimate unless he gave that estimate, and then label it as his estimate.
- Keep time saved, capacity released, cost avoidance and cash savings separate.
- Growth means an increase in talking minutes. Do not use Finance revenue figures and do not treat Finance as a blocker.
- Company goal: 20% growth with current resources (no added headcount).
- The client name is TTG.
- Status: the IMS performance dashboard and pre-scheduled sessions are proposals, not done. MasterWord submission automation and Kalam learning are in progress.

## Content that must stay
- The KALAM Way and the company's 5 goals stay clearly stated, with each piece of work mapped to a goal. They are agreed with management: no "draft" label.
- Do not drop anything he added. Do not add sections or projects he did not ask for.
- "Where do we stand" is about automation status: manual vs automated processes, manual hours, errors, project status. Not ops KPIs like occupancy or abandon rate.

## Words to avoid
- No Teleperformance or TOPS references, and nothing from the TOPS PDCA guide. Use plain KALAM terms staff understand.

## Look and feel
- Light futuristic theme. Never a dark theme: he finds dark pages hard to read.
- Kalam colours: plum `#4B154A` / `#79417F`, yellow `#FFC629`, light background `#F7F3FA`, dark text `#1F1422`. Keep text contrast readable.
- Main pages: mostly charts, minimal text. Every page must work on a phone (no sideways scrolling).

## Checks before any commit
Run from `ims-program/`:
- `node tools/validate.js` data check (must say "Data check passed")
- `node tools/e2e.js` browser check of every route on desktop and phone (needs Playwright)
Also run `bash .claude/hooks/check-site.sh` from the repo root (banned words, dark theme, validate).
Fix the data, never the check. Report failures to him as they are.

## Specialist agents (`.claude/agents/`)
27 specialist agents (operations, reporting, project management, training, testing and site design) chosen from from the open-source agency-agents collection (MIT licence, see `LICENSE-agency-agents.txt`). They are generic templates written for other companies. The rules in this file always win over anything an agent file says: no invented numbers or example metrics, light theme only, plain KALAM terms, no added sections or projects.
