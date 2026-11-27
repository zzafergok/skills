# AGENTS.md — Skill Authoring & Quality Standards

This file defines the mandatory workflow and quality bar for creating, updating, consolidating, or auditing skills in this repository.

## 1. Repository Layout

Every skill lives under one of the category directories as `<category>/<skill-name>/SKILL.md`:

- `01-ai-intelligence/` — LLMs, prompting, RAG, voice, multimodal AI, deep research
- `02-software-architecture/` — system design, C4, ADRs, cross-cutting architecture
- `03-mobile-development/` — Flutter, iOS/Swift, mobile UI/UX, native interop
- `04-frontend-development/` — Next.js, React, UI systems, shadcn, Three.js, design-to-code
- `05-backend-development/` — APIs, auth, Node.js/TypeScript services, SQL, migrations
- `06-product-strategy/` — discovery, PRDs, roadmaps, PMBOK, product strategy, GTM
- `07-marketing-finance/` — marketing, SEO, brand, billing, financial modeling
- `08-engineering-quality/` — code review, QA, Playwright, security, audits, observability
- `09-planning-process/` — implementation planning, task breakdown, workflow consolidation
- `10-research-data/` — data engineering, visualization, storytelling, search strategy
- `11-general-tools/` — brainstorming, writing/humanizing, document conversion, memory

Optional subdirectories inside a skill folder (used for progressive disclosure):

- `references/` or `rules/` — detailed catalogs, framework rules, or code templates
- `scripts/` — deterministic helper utilities
- `assets/` — templates or static assets
- `evals/` — trigger and quality evaluation cases (e.g., `evals.json`)

## 2. Pre-Creation Workflow (Before Writing Any File)

1. **Check for overlap:** Search `README.md` and existing `**/SKILL.md` files first.
   - If an existing skill already covers the domain, extend or refine it instead of creating a duplicate.
   - If the new skill sits near an existing one (e.g., general vs. stack-specific), define explicit handoff boundaries in both `description` fields (`Use for X; use <sibling-skill> for Y`).
2. **Choose the right category and slug:**
   - Use lowercase `kebab-case` (`[a-z0-9-]+`, max 64 chars).
   - Ensure the folder name and frontmatter `name` are identical and unique across the entire repository.
3. **Plan progressive disclosure:**
   - Keep `SKILL.md` lean and decision-oriented; place long code examples, catalogs, and deep reference tables in `references/*.md`.

## 3. Authoring Standards (`SKILL.md`)

### YAML Frontmatter

- Use only keys supported by `tools/validate_skills.rb`: `name`, `description`, `license`, `metadata` (avoid platform-specific keys like `allowed-tools` unless strictly required).
- **`description` rules:**
  - Non-empty, `<= 1024` characters, no `<` or `>` characters.
  - State **what** the skill does, **when to trigger** (`Use when...`), and **when NOT to trigger / sibling handoff** (`Do not trigger for...` / `Use <other-skill> for...`).
  - Keep credits, changelogs, and author links out of `description` (put attributions in a `## Reference` section at the bottom of `SKILL.md`).

### Body Structure & Content Quality

- **Language:** Write skills in English (unless non-English text is an explicit subject example).
- **Target length:** Aim for **50–180 lines** in `SKILL.md` (anything above 500 lines triggers a validator warning).
- **Recommended sections:**
  1. **Scope / When to Use** (and explicit boundaries vs. related skills)
  2. **Inspect First** (check project configs/versions—`package.json`, `pubspec.yaml`, `pyproject.toml`, `AGENTS.md`—before proposing patterns)
  3. **Core Principles & Decision Workflow** (tradeoffs, invariants, step-by-step methodology)
  4. **Reference Links** (relative Markdown links to `references/*.md` when needed)
  5. **Verification / Pre-Delivery Checklist** (concrete checks before completing work)
- **Portability & Evergreen Rule:**
  - Never hardcode personal machine paths (e.g., `/Users/<username>/...`), private repo/brand names, or single-project opinions as universal rules.
  - Avoid outdated/deprecated APIs, legacy imports, or frozen model IDs as defaults; always instruct the agent to verify current installed versions and official docs for version-sensitive APIs.

## 4. Retiring, Renaming, or Merging a Skill

When deprecating or consolidating a skill:

1. Search all `**/SKILL.md` files for references to the old skill slug and update them to the replacement skill.
2. Update the `Birleştirilen Eski Adlar` mapping table in `tools/update_readme.rb`.
3. Remove the obsolete skill folder and regenerate `README.md`.

## 5. Mandatory Verification Before Finishing

Run these checks from the repository root after any skill addition, edit, rename, or removal:

```bash
ruby tools/validate_skills.rb
ruby tools/update_readme.rb
git status -s
```

Pass criteria:

- `tools/validate_skills.rb` reports **`0 error(s), 0 warning(s)`**.
- Every relative Markdown link in `SKILL.md` resolves to an existing local file.
- `README.md` is regenerated cleanly via `tools/update_readme.rb` (never hand-edit the catalog table in `README.md`).
- No `.DS_Store`, temporary artifacts, hardcoded personal paths, or stale cross-skill references remain in the diff.
