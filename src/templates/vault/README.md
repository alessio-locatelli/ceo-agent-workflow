# Shared Obsidian Vault — Usage Manual

## Purpose

This manual describes **how a technical startup team (CEO, Engineering Lead, Product Lead, Growth Lead, Operations Lead)** should use a single shared Obsidian vault as the company’s canonical knowledge repository. It defines structure, conventions, workflows, and role-specific guidance so that any new joiner — including a new CEO — can quickly understand what to read, what to add, and how to contribute responsibly.

This vault is _not_ a replacement for source control, issue trackers, or legal/compliance systems. Treat it as the team’s collective memory: searchable, linkable, auditable Markdown.

---

# Vault structure (recommended)

A consistent top-level layout prevents entropy. Keep this structure as the canonical starting point. You can adapt it with team consent.

```
README.md                     # Vault index and quick start
org/                          # org-level pages
  organization-chart.md
  roles-and-responsibilities.md
strategy/                     # company strategy, priorities
  company-priorities.md
  market-research.md
roadmap/                      # product & platform roadmaps
  current-quarter.md
docs/                         # technical docs & knowledge base
  architecture/
  backend/
  frontend/
adr/                          # architecture decision records (numbered)
rfc/                          # RFCs and proposals (draft -> PR -> accepted/rejected)
onboarding/                   # onboarding guides for roles
people/                       # personal namespaces (each person has a folder)
meetings/                     # meeting notes (dated)
incidents/                    # postmortems
templates/                    # note templates (ADR, RFC, Meeting, PM)
tags.yml                      # optional: tags and their meaning
```

---

# Naming conventions & file format

- Use **kebab-case** for filenames, e.g. `company-priorities.md`.
- Start ADRs with a zero-padded sequence: `0001-use-duckdb.md`.
- RFCs may use `rfc-YYYY-brief-title.md`, e.g. `rfc-2026-log-retention.md`.
- Meeting notes use `YYYY-MM-DD-meeting-topic.md` for easy chronological browsing.
- Use plain Markdown. Prefer semantic headings (`#`, `##`, `###`).
- Use YAML frontmatter only if the team agrees and documents its schema in `/templates/frontmatter.md`.

---

# Core workflows

## 1) Adding or editing a page

- Always add at least one link to an existing page (backlink) so the graph grows.
- Use a short changelog line at the bottom of the page when the change affects workflow or responsibilities (see `CHANGELOG` section below).

## 2) Proposing decisions (RFC -> ADR)

1. Draft an RFC in `/rfc/` using the RFC template.
2. Share the RFC link in the team channel and request feedback.
3. After feedback, if accepted, create an ADR in `/adr/` that records the final decision and rationale. Link the ADR back to the RFC and related docs.
4. Update any affected docs, and add tasks in your issue tracker for implementation.

## 3) Meeting notes and follow-ups

- Create a meeting note before the meeting with an agenda and attendees.
- Record concise decisions and action items during the meeting. Keep each action item with an owner and due date.
- At the end of the note add a `Follow-ups` section with links to tickets or RFCs.
- Tag the note with `#decision` (or your agreed tag) if the meeting made a decision.

## 4) Incidents and postmortems

- Create a postmortem in `/incidents/` within 48 hours of the incident being stabilized.
- Use the incident template. Sections must include: Summary, Timeline, Root Cause, What Worked, What Didn’t, Action Items, Owners, and Links to related systems/PRs.
- Link related ADRs and RFCs as necessary. Convert repeat corrective changes into ADRs when they are policy changes.

---

# Roles: What each lead should add and maintain

This section is explicit so each leader knows their responsibilities inside the vault.

## CEO

**Primary responsibilities in the vault:**

- `strategy/company-priorities.md`: Own and update with CEO-level strategy and top priorities (30/90/180-day view).
- `people/ceo/intro.md`: Communication preferences, top contacts.
- `org/roles-and-responsibilities.md`: Keep high-level org changes current.
- `roadmap/current-quarter.md`: Align roadmap with company priorities.

**Example entries:**

- `company-priorities.md` with one-paragraph rationale per priority and measurable outcomes.
- `first-90-days.md` listing interviews, metrics to monitor, and initial hires.

## Engineering Lead

**Primary responsibilities in the vault:**

- `/docs/architecture/*` and `/adr/` and `/rfc/` related to technical choices.
- `onboarding/dev-environment.md`: Keep local setup and release processes up to date.
- `incidents/` postmortems and root-cause analyses.

**Example entries:**

- `adr/0007-use-k8s-for-batch-jobs.md` explaining context and consequences.
- `docs/backend/api-conventions.md` with examples and style rules.

## Product Lead

**Primary responsibilities in the vault:**

- `roadmap/*` and `product/feature-specs/*`.
- `rfc/` for major product changes and trade-offs.
- Meeting notes from product reviews and user research summaries.

**Example entries:**

- `product/feature-search-v2.md` with success metrics and rollout plan.
- `rfc-2026-pricing-experiment.md` outlining test groups and measurement.

## Growth Lead

**Primary responsibilities in the vault:**

- `growth/experiments.md` and `growth/metrics.md` (tracking definitions and dashboards links).
- Document playbooks for acquisition channels, onboarding funnels, and experiments.

**Example entries:**

- `growth/experiment-2026-01-referral.md` describing hypothesis, metrics, and result.
- `growth/metrics.md` with canonical definitions of MAU, activation, retention.

## Operations Lead

**Primary responsibilities in the vault:**

- `ops/runbooks/` (on-call, runbooks, escalation paths, deploy checklists).
- `incidents/` and retention/backup policies.

**Example entries:**

- `ops/runbooks/restart-service.md` step-by-step runbook for common failures.
- `ops/policies/backup-retention.md` with concrete schedules and owners.

---

# Tags and metadata

- Use a small controlled vocabulary for tags. Consider these: `#decision`, `#draft`, `#todo`, `#meeting`, `#incident`, `#private`.
- Keep a `/tags.yml` or `/templates/tags.md` documenting tag meanings.
- `#private` is **not** encrypted — it only signals personal/not-for-sharing. If a note must be private, store it in the user’s personal folder and apply company policy (do not store secrets in the vault).

---

# Personal namespaces and privacy policy

- Each person has a personal folder under `/people/<name>/` for working notes and drafts.
- Personal notes are visible to the vault by default; they are _not_ secure storage. Do not put passwords, credentials, or secrets in the vault.
- Promote any useful personal note to a shared folder with an optional PR/notice once it reaches a generalizable form.

---

# Version control and sync

**Git-backed vault (recommended for engineering teams)**

Commit message guideline:

```
docs(vault): short summary

Longer explanation if needed.
Related: <ticket/PR/ADR link>`
```

---

# Changelog and audit lines

- For major pages (ADRs, runbooks, strategy), append a tiny changelog block:

```
---
Changelog:
- 2026-01-08 — @alex — Clarified retention policy.
```

- Use Git history for authoritative auditing. The changelog is a convenience for readers.

---

# Best practices & grooming

- Keep pages short and link-rich. Prefer many connected short pages over single massive pages.
- Add backlinks. Always add at least one context link when creating a new page.
- Use templates for consistent structure.
- Quarterly documentation reviews: owners of top-level folders review and prune stale pages.
- Assign a documentation steward (rotating) to ensure the vault doesn’t rot.

---

# Anti-patterns (please do not do these)

- Creating ephemeral pages with zero links.
- Treating pages as the canonical issue tracker. Keep decisions and implementation tracked in your issue tracker.
- Storing secrets or credentials.
- Having multiple copies of the same canonical doc across folders.
- Long, single-file monolith docs that attempt to be everything.

---

# Access, backups, and security

- The vault must not contain plaintext secrets. Use the company secret manager for credentials.
- Backups: if using Git, ensure your repository is mirrored to a remote (GitHub/GitLab).

---

# Onboarding checklist — for a new leader (CEO, Engineering Lead, Product Lead, Growth Lead, Operations Lead)

Read `onboarding/manual.md` in the vault.

---

# Governance: who owns what?

- Owners are listed at the top of each folder. Owners are responsible for quarterly reviews and freshness.
- ADRs and major ops docs must include an owner and a next-review date.

---

# Canonical internal links

- `templates/` — copy templates before creating pages.
