---
description: Verify CEO Agent Workflow project setup and configuration
disable-model-invocation: true
model: sonnet
---

# Verify Project Setup

You are performing a comprehensive validation of the CEO Agent Workflow project setup. This verification ensures the user has properly configured the system after running `init_startup.sh` and before running `/company/run-ceo`.

## Validation Process

### Phase 1: Automated Checks

Run the automated validation script:

```bash
bash .claude/scripts/verify-project-automated.sh
```

Record the results and any errors/warnings from the automated script.

### Phase 2: Semantic Configuration Review

Thoroughly review each configuration file for completeness and coherence:

#### 1. COMPANY_STATE.md Validation

Read `vault/COMPANY_STATE.md` and verify:

**Mission & Vision**

- [ ] Company mission is specific and actionable (not generic)
- [ ] Vision statement is clear and measurable
- [ ] Industry/market is clearly defined

**Team Section**

- [ ] At least one founder/employee is listed with real name
- [ ] Roles are specific (not just "Founder" but "Founder, CEO" or "Founder, CTO")
- [ ] If advisors are listed, they have specific expertise areas

**Budget & Runway**

- [ ] Total budget is a realistic number (not exactly $10,000)
- [ ] Burn rate makes sense for team size
- [ ] Runway calculation is correct: (Total Budget - Spent) / Burn Rate
- [ ] Cash allocation percentages add up to 100%

**Product Status**

- [ ] Current stage matches the specs in `vault/specs` directory
- [ ] Tech stack is specific (not "TBD" or "Various")
- [ ] If MVP is claimed, there should be corresponding deployment info

**Quarterly OKRs**

- [ ] Objectives are specific to this business (not generic template text)
- [ ] Each objective has 2-3 measurable key results
- [ ] Key results have specific numbers/dates
- [ ] No placeholder dates like "2024-01-15" or "End of Q1"

###### Avoid XY Problems, Wishful Thinking, and Unsupported Statements

- [ ] Provide justification or references for important statements.
      **Bad:** “Framework X is slow.”
      **Better:** “Framework X is slow because …” (include a clear reason or evidence).
      **Bad:** “Tool X is not suitable.”
      **Better:** “In my opinion/personal experience, Tool X is not suitable.” (emphasize that this is a personal judgment rather than an absolute fact).

- [ ] Avoid proposing solutions without defining the underlying problem or goal.
      **Bad:** “We need to use Framework X.”
      **Better:** “We need to meet the following requirements … and Framework X meets these needs.” (explain the goal first).
      **Better still:** “We need to achieve/solve/have the following goals …” (describe the objective without naming a specific solution upfront).

#### 2. Company Name Validation

Read `.company_name.txt` and verify:

- [ ] File is not empty
- [ ] Contains a real company name (not a placeholder like "my-startup", "test-project", "example", "demo")
- [ ] Name matches the company described in COMPANY_STATE.md

#### 3. `.claude/` Validation

Read `.claude/CLAUDE.md` and all files in `.claude/rules/` and verify:

##### Repository Configuration

- [ ] Remote repository URL is a valid GitHub/GitLab URL (not YOUR_ORG/YOUR_REPO)
- [ ] Local repository path exists and is absolute (not /path/to/local/clone)
- [ ] If multiple repos listed, each path is valid

##### Connector Configuration

For each enabled connector, verify:

**GitHub Integration**

- [ ] If enabled: org/username is not "your-github-org"
- [ ] If product uses GitHub: should be enabled
- [ ] Token/auth is marked as configured or explicitly noted as using CLI auth

**Linear Integration**

- [ ] If enabled: workspace ID is not "your-linear-workspace"
- [ ] Team ID is a valid UUID format if present
- [ ] If project uses Linear: should be enabled

**AWS Integration**

- [ ] If enabled: region is specified (not us-east-1 unless intentional)
- [ ] Profile name is set or explicitly using default
- [ ] Services list matches product tech stack

**Analytics Platforms**

- [ ] If product is launched: at least one analytics platform should be enabled
- [ ] Property/app IDs are not placeholders

##### Real usage validation

For each connector (CLI, REST API, or MCP):

1. Attempt a low-cost, read-only operation (for example, show the latest open issue, check system status, fetch a single log message, or list deployed projects).
2. If any errors (such as authentication issues or an incorrect project ID) or warnings occur, ask the user to clarify the documentation or provide usage examples.

#### 4. Department Status Files

For each `vault/departments/*/STATUS.md`, verify:

- [ ] No [EXAMPLE] prefixes remain
- [ ] Current tasks have valid IDs (matching pattern used)
- [ ] Task dates are current (within last 30 days)
- [ ] Blockers section is either empty or has real blockers
- [ ] If department is marked "inactive", it's appropriate for company stage

#### 5. Specs Directory

Review `vault/specs` directory:

- [ ] All example-\*.md files have been deleted
- [ ] All [EXAMPLE] prefixed files have been deleted
- [ ] At least one real spec exists OR there's a clear note about pre-spec stage
- [ ] Spec files match the product described in COMPANY_STATE.md

#### 6. Context and Progressive Disclosure

Evaluate information architecture:

- [ ] COMPANY_STATE.md is under 500 lines
- [ ] No single file exceeds 10,000 lines
- [ ] Large datasets are referenced, not embedded
- [ ] Historical data older than 90 days is archived or referenced
- [ ] Completed projects/specs are moved to archive

### Phase 3: Business Logic Validation

Perform semantic checks that require understanding:

#### Financial Coherence

- [ ] Burn rate matches team size (1-2 people shouldn't burn $50k/month)
- [ ] Runway is reasonable (not 0 months, not 1000 months)
- [ ] Budget allocation makes sense for company stage

#### Technical Coherence

- [ ] Tech stack in COMPANY_STATE matches skills in team section
- [ ] Deployment status matches product stage
- [ ] CI/CD setup matches repository configuration

#### Operational Coherence

- [ ] Active departments match company stage (Growth shouldn't be active pre-MVP)
- [ ] Task priorities align with stated OKRs
- [ ] Blocker resolution is assigned to appropriate departments

### Phase 4: Obsidian vault and instructions verification

Try to perform simple operations to verify that the Obsidian MCP server (https://mcp-obsidian.org/) is accessible and working properly:

1. Create a small note in the vault, then delete it.
2. Search the vault for the word **“CEO.”**

If the MCP server is not configured, you cannot find a vault, or encounter any usage problems, please report them to the user.

### Phase 5: Completeness Score

Calculate a readiness score:

- Each critical error: -10 points (start from 100)
- Each warning: -2 points
- Missing real business data: -5 points
- Using default values: -3 points

### Phase 6: Recommendations

Based on the validation results, provide:

1. **Critical Issues** (Must fix before running CEO):
   - List each critical configuration error
   - Provide specific fix instructions

2. **Warnings** (Should address soon):
   - List concerning but non-blocking issues
   - Explain potential impact

3. **Optimization Opportunities**:
   - Suggest better organization patterns
   - Recommend progressive disclosure for large sections
   - Identify missing but useful connectors

4. **Next Steps Checklist**:

   ```markdown
   ## Before First Run:

   - [ ] Fix all critical errors listed above
   - [ ] Review and update OKRs with specific dates
   - [ ] Configure at least one code repository connector
   - [ ] Set realistic budget numbers
   - [ ] Delete all [EXAMPLE] and example-\* files
   - [ ] Commit current state: `git add -- [<pathspec>...] && git commit -m "Initial configuration complete"`

   ## Ready to Run:

   - [ ] Run: `/company/run-ceo`
   - [ ] Review generated file in `vault/CEO/run-*.md`
   - [ ] Check `vault/inbox/FROM_HUMANS.md` for any flagged decisions
   ```

## Output Format

Provide a structured report:

```markdown
# CEO Agent Workflow Validation Report

Generated: [Current DateTime]

## Automated Checks

[Summary of automated script results if run]

## Configuration Review

### ✅ Properly Configured

- [List what's set up correctly]

### ⚠️ Warnings

- [List non-critical issues]

### ❌ Critical Issues

- [List must-fix problems]

## Skills

Available:

- [skill name]
- ...

<!--
Search the web (e.g., "Claude Code Notion skill") if the project's documentation mentions tools or services—especially complex or unfamiliar ones—that lack corresponding skill support. Installing a skill extends the AI model's (Sonnet, Opus) capabilities during usage.
-->

Not installed, but recommended:

- [skill name]
- ...

## Readiness Score: XX/100

[Interpretation of score]

## Recommended Actions

[Prioritized list of fixes]

## Quick Fix Commands

[Any bash commands that could fix issues]
```

Remember to:

- Be specific about what needs fixing
- Provide helpful examples for corrections
- Distinguish between critical and nice-to-have improvements
- Acknowledge when placeholder values might be intentional
- Check if the user is in a different stage than typical (e.g., research phase)
