# Project instructions: HealthLens

## What this is
HealthLens (Track A) and HealthLens Voice (Track B): a health-report assistant. Gemini reads a report into JSON, fixed rules flag values, an agent explains results and builds a diet and exercise plan, and a PDF summary goes to the doctor. Track B adds voice.

## Read first
`healthlens-context/constraints.md`, `healthlens-context/decisions.md`, `healthlens-context/mental-model.md`, `healthlens-context/architecture.md`, `healthlens-context/handover.md`.

## Rules
- Never diagnose. Always include the disclaimer. Critical values advise seeing a doctor.
- Flags come from the rule engine, not the model.
- Mask names and IDs before model calls. Use synthetic reports only.
- Never commit secrets. Use `.env` from `healthlens-context/env.template.md` / `.env.example`.
- Do not hard-code model IDs. Read them from environment variables.
- Be honest: say when you are unsure, do not invent URLs, papers, quotes or statistics, and flag anything that may have changed recently.
- Do not change a decision in `decisions.md` without asking. Add new decisions there.
- Prefer one finished end-to-end flow over extra features.
- Reuse SomnoCare modules only after reading the code, and keep ownership and credit clear.

## Update after every task
Tick `healthlens-context/checklist.md`, add issues to `healthlens-context/bugs.md`, and note changes in `healthlens-context/diffs.md`.
