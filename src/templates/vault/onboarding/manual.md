## Onboarding checklist — for a new leader (CEO, Engineering Lead, Product Lead, Growth Lead, Operations Lead)

This section defines the **canonical onboarding flow** for any new leadership role joining the company. The goal is to quickly build shared context, establish ownership, and begin contributing to the vault in a way that strengthens collective memory rather than creating noise.

### Step 1: Read for orientation (Day 1–2)

Read these pages in order. Do not edit yet; first build a mental map.

1. `README.md`
   Understand the purpose of the vault, structure, and contribution rules.

2. `org/organization-chart.md`
   Learn reporting lines, ownership, and current team shape.

3. `org/roles-and-responsibilities.md`
   Understand decision boundaries and interfaces between roles.

4. `strategy/company-priorities.md`
   Read the current company priorities and rationale.

5. `roadmap/current-quarter.md`
   See how strategy translates into execution.

6. `adr/` (scan recent ADRs)
   Understand major irreversible or high-impact decisions.

7. `incidents/` (last 3–6 months)
   Learn where the system or organization has failed and how it responds under stress.

8. `meetings/` (latest executive or cross-lead sync notes)
   Observe how decisions are made and recorded.

---

### Step 2: Create your personal anchor page (Day 2–3)

Create a page at:

```
people/<your-name>/intro.md
```

This page should include:

- Your role and scope.
- Your preferred communication style (async vs meetings, response expectations).
- How and when you want to be involved in decisions.
- Your initial focus areas for the first 30–90 days.

This page acts as a **stable reference point** for everyone else and should be linked from relevant org or strategy pages.

#### Example: CEO `people/ceo/intro.md` (boilerplate)

```
# CEO — First-name Last-name — Intro

I prefer short weekly executive syncs (30m) and async updates on Fridays. My priorities for the first 90 days are:
1. Stabilize revenue and runway.
2. Improve onboarding conversion by X%.
3. Hire for backend developer and head of sales.

If you want me involved in a decision, create an RFC and tag `@ceo` in the PR.
```

---

### Step 3: Declare ownership and review areas (Week 1)

Identify which parts of the vault you are responsible for keeping correct and current.

- Add yourself as an owner at the top of relevant folders or documents.
- Skim those areas for obvious gaps, contradictions, or outdated assumptions.
- Do **not** rewrite immediately; instead, note issues and decide which need RFCs.

Ownership is about **stewardship**, not authorship.

---

### Step 4: Make your first meaningful contribution (Week 1–2)

Your first addition should improve shared clarity, not just record your presence.

Good first contributions include:

- Clarifying or updating an existing strategy, roadmap, or policy page.
- Writing an RFC for a change you expect to propose.
- Adding missing context to a frequently referenced document.
- Creating an onboarding page for your role if it does not exist.

Avoid large, sweeping edits without discussion. Use RFCs for changes that alter direction, policy, or responsibilities.

---

### Step 5: Establish your decision-making interface (Week 2)

Make it explicit how decisions involving your role should flow.

- Update your `intro.md` if needed.
- Reference the RFC → ADR workflow if you want decisions documented.
- Link to examples of “good” RFCs or ADRs if standards matter to you.

The vault works best when decision paths are predictable and documented.

---

## CEO-specific onboarding and responsibilities

In addition to the general steps above, the CEO has explicit vault responsibilities because the CEO’s context-setting role affects the entire organization.

### CEO — first actions (Week 1)

In addition to the general onboarding steps:

1. Review and, if necessary, update:
   - `strategy/company-priorities.md`
     Add or revise 30 / 90 / 180-day priorities with clear rationale and success signals.
   - `roadmap/current-quarter.md`
     Ensure alignment between strategy and execution.

2. Create or update:
   - `people/ceo/intro.md`
     Include communication preferences, escalation expectations, and how strategic decisions should be proposed (e.g., RFC required or not).

3. Scan all recent postmortems in `incidents/`
   Look for systemic patterns (process, incentives, ownership), not just technical causes.

4. Schedule a short documentation alignment sync with:
   - Engineering Lead
   - Product Lead
     The goal is to agree on how ADRs, RFCs, and roadmap changes will be handled going forward.

### CEO — ongoing stewardship

The CEO is expected to:

- Keep company priorities coherent across strategy, roadmap, and execution docs.
- Ensure major strategic decisions are recorded (via ADRs where appropriate).
- Model good vault behavior: writing clearly, linking context, and avoiding off-the-record decisions.

When the CEO writes clearly, the organization follows.
