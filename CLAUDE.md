## Project Overview

This is the **bootstrap project** for CEO Agent Workflow — a file-driven agent orchestration framework that enables technical startups to run their operations through Claude Code. This repository contains the initialization script and templates that generate new CEO agent framework projects.

**Important distinction**: This repository is NOT a generated project. It contains:

- `src/init_startup.sh` — The bootstrap script that creates new projects
- Default agent definitions, templates, and framework files
- Pre-commit hooks and CI/CD configuration for the bootstrap project itself

When users run `./src/init_startup.sh my-startup`, it creates a separate directory with the complete framework structure.

### Settings Files

Two settings files exist with different purposes:

- **`.claude/settings.local.json`** (this bootstrap project): Development configuration for working on the bootstrap project itself. Uses `.local.json` convention to indicate machine-specific settings not meant to be copied to generated projects.

- **`src/templates/_claude/settings.json`** (copied to generated projects): Runtime configuration for generated CEO framework projects. Contains MCP permissions for Obsidian vault access.

## Development Commands

### Testing the Bootstrap Script

```bash
# Create a test project
./src/init_startup.sh test-project

# Verify the generated structure
cd test-project && tree -a -I .git

# Test in Claude Code (from test-project directory)
/company/run-ceo
```

### Pre-commit Hooks

Hooks will run automatically on commit. The hooks enforce:

- Trailing whitespace removal
- End-of-file fixes
- YAML/JSON/TOML validation
- Markdown formatting (via Prettier)
- Link checking (lychee)
- Typo detection (codespell, typos)
- Secret detection (detect-secrets)
- Commit message conventions (gitlint)

### Linting

Always run `shellcheck <path/to/script.sh>` and resolve all warnings.

## Architecture

### Project Architecture Requirements

#### Provider-Agnostic

The project currently supports only Claude Code. However, prompts and scripts must be structured to allow straightforward integration of additional AI coding agents in the future.

#### Configurable and Extensible

The CLI tool must provide options to cover common use cases, such as specifying the target project directory, project name, and similar settings. Users should be able to override or extend the default configuration to fit their workflow.

#### Low Coupling and High Cohesion

- Features and dependencies should be modular and easy to remove or disable.
- Users who do not require Obsidian should be able to skip its installation; the local vault directory must continue to function as a standard folder containing Markdown files.
- Users must have full access to all generated files, including configuration files such as `.pre-commit-config.yaml`, `.gitlint`, `lychee.toml`, `.claude/config.local.json`, and others, allowing complete customization.

### Bootstrap Process

The `src/init_startup.sh` script generates a complete project structure:

1. **Creates directory structure**: `.claude/`, `CEO/`, `departments/`, `inbox/`, `metrics/`, `specs/`, `templates/`
2. **Generates configuration files**:
   - `.claude/CLAUDE.md` — Project-specific config (repository URLs, connector configs)
   - `COMPANY_STATE.md` — Canonical company state (mission, OKRs, team, budget)
3. **Creates agent definitions** in `.claude/agents/`:
   - `engineering.md` — Code implementation, PRs, bug fixes
   - `product.md` — Specs, priorities, customer feedback
   - `ops.md` — Infrastructure, deployments, cost management
   - `growth.md` — Analytics, conversion optimization (dormant until MVP)
4. **Generates skills**: `.claude/skills/company/run-ceo.md` — CEO session routine
5. **Creates templates and examples**: Marked with `[EXAMPLE]` for users to review and delete

## Commit Conventions

Follow conventional commit format enforced by gitlint:

```
type: subject (max 72 chars)

Optional body with more details. Max 100 chars per line.
```

**Avoid meaningless commit messages** like "apply reviewer feedback", "resolve remarks", "WIP", "address code review feedback". Instead, describe what changed and why.

### When to Commit

**Always commit changes when a task is completed successfully.** After making code changes, fixing bugs, or implementing features:

1. **Verify the changes work** — Run tests, linting, or validation as appropriate
2. **Create a commit immediately** — Don't leave successful changes uncommitted
3. **Explain what and why** — The commit message must include:
   - **What changed**: Specific files, functions, or behaviors modified
   - **Why it changed**: The rationale, problem solved, or improvement made

Example of a good commit message:

```
fix: resolve shellcheck warnings in verify script

Replace 'ls | grep' pattern with glob arrays and nullglob for more
robust file existence checking. This eliminates SC2010 warnings and
handles filenames with spaces and special characters correctly.
```

**Bad examples** (too vague):

- "fix: update script" ❌
- "refactor: improve code" ❌
- "fix: address feedback" ❌

## Testing Guidelines

### Manual Testing Checklist

When modifying `src/init_startup.sh`:

1. **Test with various inputs**:

   ```bash
   ./src/init_startup.sh test-project
   ./src/init_startup.sh "project-with-dashes"
   ./src/init_startup.sh ""  # Should show usage or handle gracefully
   ```

2. **Verify generated structure**:
   ```bash
   cd test-project
   ls -la .claude/agents/
   ls -la vault/departments/
   head vault/COMPANY_STATE.md
   head .claude/CLAUDE.md
   ```

### AI Prompt Testing

Agent definitions and slash commands cannot be automatically tested. For changes to:

- `.claude/agents/*.md` (in the script's heredocs)
- `.claude/skills/company/run-ceo.md` (in the script's heredocs)

Manual testing is required:

1. Generate a test project
2. Run the agent/command in Claude Code
3. Verify behavior matches intent
4. Request peer review from maintainers

## Review checklist

- Agent skills (files in `src/templates/**/skills/**/*.md`) follow the specification and best practices documented at https://code.claude.com/docs/en/slash-commands and https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices.
- AI prompts (`src/templates/_claude/**/**/*.md` files) follow prompt‑engineering best practices:
  - token efficiency
  - no duplicate instructions across skills, memory files, and agents
  - the instructions are clear
  - no AI slop (sentences that may look okay in isolation but are meaningless or wrong in context)
- Proper and suitable Markdown formatting.
- The text is grammatically correct and sounds professional.
- Bash scripts (project bootstrap, project update) are in sync with the template layout.
- AI agents (CEO, engineering, etc.) have high‑quality professional prompts that ensure they act as real employees and guide what actions they need to take.
- The information is consistent (no references to renamed files, no conflicting facts, etc.).
- The project is ready to be used by an end user.

## How an end user will typically use the project

1. Clone the repository.
2. Run the bootstrap script.
3. Fill in the company details.
4. Run the “verify project” AI skill.
5. Run the “CEO session” AI skill.

## Important Constraints

### What NOT to Do

- **Do not add business-specific features**: The framework must remain business-agnostic
- **Do not modify generated project structure without updating documentation**: Changes to the bootstrap script must reflect in README and CONTRIBUTING
- **Do not skip pre-commit hooks**: They enforce quality standards for the bootstrap project

### Style Guidelines

When editing the initialization script:

- **Heredocs must be indented correctly**: Use `cat > file.md << 'EOF'` with `'EOF'` to prevent variable expansion
- **Generated files should include clear comments**: Help users understand what to edit
- **Use placeholders like `{{DATE}}`, `{{MISSION_PLACEHOLDER}}`**: The script performs `sed` replacements
- **Mark example files with `[EXAMPLE]` prefix**: Users should review and delete these after setup

## File Organization

```
.
├── src/
│   └── init_startup.sh       # Main bootstrap script
├── README.md                  # End-user documentation (high-level overview)
├── CONTRIBUTING.md            # Contributor guide (development setup, workflow)
├── LICENSE.md                 # MIT license
├── .pre-commit-config.yaml    # Pre-commit hook configuration
├── .gitlint                   # Commit message linting rules
├── lychee.toml               # Link checker config
└── .secrets.baseline         # Baseline for detect-secrets
```

The bootstrap project is deliberately minimal. All framework functionality lives in the generated project structure.

## Connector Philosophy

The generated `.claude/CLAUDE.md` includes a comprehensive list of supported connectors (GitHub, GitLab, Linear, Jira, Notion, Slack, AWS, GCP, Stripe, etc.). Users configure only what they use by:

1. **CLI authentication**: `gh auth login`, `gcloud auth login`, etc.
2. **MCP servers**: Install and configure Model Context Protocol servers for services
3. **API tokens**: Store in `.env` (never committed) for direct API access

Agents fetch **live data** via these connectors rather than relying on stale local files.

## How AI Agents Store Knowledge and Communicate in the Bootstrapped Project

The auto-generated project contains an [Obsidian](https://obsidian.md/) vault. AI agents are instructed to write to the Markdown files in the vault either directly or via the [Obsidian MCP server](https://mcp-obsidian.org/).
