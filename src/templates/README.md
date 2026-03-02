# CEO Agent Workflow

A file-driven agent orchestration framework for technical startups, run via Claude Code.

## Quick Start

1. **Configure your startup** (see Post-Setup Checklist below)
2. **Run the CEO:**
   ```
   /company/run-ceo
   ```
3. **Review outputs:**
   - Session file: `vault/CEO/run-YYYY-MM-DD-HHMM.md`
   - Human reviews: `vault/inbox/FROM_HUMANS.md`

## Directory Structure

```
.
├── .claude/
│   ├── agents/           # Agent definitions (engineering, product, ops, growth)
│   ├── commands/company/ # Slash commands (run-ceo)
│   └── CLAUDE.md         # Project config + connectors
└── vault/                # Obsidian vault - company knowledge base
    ├── CEO/
    │   └── run-*.md      # Session outputs
    ├── departments/
    │   ├── engineering/STATUS.md
    │   ├── product/STATUS.md
    │   ├── ops/STATUS.md
    │   └── growth/STATUS.md
    ├── inbox/
    │   ├── FROM_AGENTS.md
    │   └── FROM_HUMANS.md
    ├── metrics/
    │   └── YYYY-MM-DD.md
    ├── specs/
    │   └── *.md
    ├── templates/
    │   └── TASK_TEMPLATE.md
    └── COMPANY_STATE.md
```

## Agents

| Agent       | Purpose                                   | Status       |
| ----------- | ----------------------------------------- | ------------ |
| CEO         | Session operations, decisions, delegation | via /run-ceo |
| engineering | Code implementation, PRs, bugs            | active       |
| product     | Specs, priorities, customer feedback      | active       |
| ops         | Infrastructure, deployments, costs        | active       |
| growth      | Analytics, conversion (post-MVP)          | dormant      |

## Human Review Required

The CEO will flag these actions for human approval:

- Payroll/billing changes
- Public releases
- Deleting files/folders (firing agents, departments)
- External API state changes
- Expenses > $500
- Mission/OKR changes
- Hiring new agents

## Post-Setup Checklist

After running `init_startup.sh`, complete these steps:

### 1. Configure Your Business

- [ ] Edit `vault/COMPANY_STATE.md`:
  - Set your mission
  - Define OKRs (objective + key results)
  - Add human team members
  - Update budget figures

### 2. Configure Integrations

- [ ] Edit `.claude/rules/`:
  - Set remote repository URL
  - Set local repository path(s)
  - Configure connectors you use (remove others)

### 3. Before the First Run

- [ ] Run `/company/verify-project` to verify setup

### 4. First Run

- [ ] Run `/company/run-ceo` to verify setup
- [ ] Review the generated session file
- [ ] Commit the initial state

## Session Frequency

The CEO is a **part-time AI**. Run sessions at whatever interval works for you:

- Daily for active development
- Weekly for maintenance mode
- Ad-hoc when needed

The CEO adapts to whatever state it finds and won't complain about gaps.

## License

Apache 2.0
