# Contributing to CEO Agent Workflow

Thank you for your interest in contributing to CEO Agent Workflow! This document provides guidelines for contributing to the bootstrap project (the initialization script, default agents, and framework templates).

## Table of Contents

- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [What You Can Contribute](#what-you-can-contribute)
- [Contribution Workflow](#contribution-workflow)
- [Testing Guidelines](#testing-guidelines)
- [Style Guidelines](#style-guidelines)
- [Pull Request Process](#pull-request-process)

## Getting Started

### Prerequisites

- Git
- [Claude Code](https://code.claude.com/docs) (for testing generated projects)
- Python 3.10+ (for pre-commit hooks)

### Understanding the Project

This repository contains the **bootstrap project**—the tooling that creates new CEO Agent Workflow projects. It is separate from the projects it generates.

| This repo contains       | Generated projects contain |
| ------------------------ | -------------------------- |
| `init_startup.sh` script | Agent definitions          |
| Default templates        | Slash commands             |
| Pre-commit configuration | Company state files        |
| CI/CD workflows          | Department structures      |

When you contribute here, you're improving the framework that all users will receive when they initialize a new project.

## Development Setup

1. **Clone the repository**:

   ```bash
   git clone https://github.com/alessio-locatelli/ceo-agent-workflow
   cd ceo-agent-workflow
   ```

2. **Install pre-commit hooks** (required before making any changes):

   ```bash
   pre-commit install && gitlint install-hook
   ```

   This ensures all commits pass linting, formatting, and security checks automatically.

3. **Verify your setup**:
   ```bash
   pre-commit run --all-files
   ```

## What You Can Contribute

### High-Impact Areas

- **Initialization Script** (`src/init_startup.sh`): Improvements to the bootstrap process, new flags/options, better error handling
- **Default Agent Definitions**: Enhancing the CEO, engineering, product, ops, or growth agents
- **Slash Commands**: New or improved commands for the generated projects
- **Documentation**: README improvements, inline comments, usage examples
- **Validation Tooling**: Scripts that help users verify their setup

### Templates and Prompts

The framework includes AI prompt templates (agent definitions, slash commands). These require careful consideration:

- Follow [Anthropic's prompting best practices](https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering/overview)
- Keep prompts clear, specific, and well-structured
- Include examples where they improve clarity
- Test with real Claude Code sessions when possible

### Out of Scope

- Features specific to individual companies (the framework should remain business-agnostic)
- End-user project customizations (those belong in the generated projects, not here)

## Contribution Workflow

1. **Check existing issues**: Look for open issues or discussions related to your idea
2. **Open an issue first**: For significant changes, open an issue to discuss before coding
3. **Fork and branch**: Create a feature branch from `main`
4. **Make changes**: Follow the style guidelines below
5. **Test thoroughly**: See [Testing Guidelines](#testing-guidelines)
6. **Submit PR**: Follow the [Pull Request Process](#pull-request-process)

## Testing Guidelines

### Bash Scripts

If you modify `src/init_startup.sh` or add new scripts:

1. **Run locally** with various inputs:

   ```bash
   # Test with a simple project name
   ./src/init_startup.sh test-project

   # Test with edge cases
   ./src/init_startup.sh "project with spaces"  # Should handle or reject gracefully
   ./src/init_startup.sh ""  # Should show usage
   ```

2. **Verify the generated structure**:

   ```bash
   cd test-project
   tree -a -I .git
   ```

3. **Test in Claude Code**: Open the generated project and verify slash commands work

If you modify `src/upgrade.sh`:

1. **Create a test project and customize it**:

   ```bash
   ./src/init_startup.sh /tmp/test-upgrade
   cd /tmp/test-upgrade
   git config user.name "Test" && git config user.email "test@test.com"
   git add . && git commit -m "test: init" -q
   echo "# My Custom Config" > .claude/rules/connectors.md
   echo "# My Company" > vault/COMPANY_STATE.md
   git add . && git commit -m "test: customize" -q
   ```

2. **Run the upgrade script**:

   ```bash
   cd /path/to/bootstrap-repo
   ./src/upgrade.sh /tmp/test-upgrade
   ```

3. **Verify preserved files are intact**:

   ```bash
   cd /tmp/test-upgrade
   head -1 .claude/rules/connectors.md  # Should show "# My Custom Config"
   head -1 vault/COMPANY_STATE.md  # Should show "# My Company"
   git diff  # Review what was updated
   ```

### AI Prompt Templates

Agent definitions and slash commands cannot be automatically tested. For these:

1. **Manual review**: Ensure they follow prompting best practices
2. **Real-world testing**: Run them in Claude Code to verify behavior
3. **Peer review**: Request review from maintainers familiar with prompt engineering

---

Thank you for contributing to CEO Agent Workflow! Your efforts help make AI-powered business operations more accessible and effective for startups everywhere.
