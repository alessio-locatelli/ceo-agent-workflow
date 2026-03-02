#!/usr/bin/env bash
set -euo pipefail

# init_startup.sh — Bootstrap script for CEO Agent Workflow
# Usage: ./init_startup.sh [project_path]
# Creates a complete file-driven agent orchestration structure for a technical startup.
# The project_path can be a simple name (creates in current directory) or a full/relative path.

PROJECT_PATH="${1:-my-startup}"
PROJECT_NAME="$(basename "$PROJECT_PATH")"
DATE_TODAY=$(date +%Y-%m-%d)

# Determine script directory to locate templates
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"

# Validate template directory exists
if [ ! -d "$TEMPLATE_DIR" ]; then
    echo "Error: Template directory not found at $TEMPLATE_DIR" >&2
    exit 1
fi

# Check if project directory already exists
if [ -e "$PROJECT_PATH" ]; then
    echo "Error: Directory '$PROJECT_PATH' already exists" >&2
    exit 1
fi

echo "Creating project: $PROJECT_NAME at $PROJECT_PATH"
mkdir -p "$PROJECT_PATH"
cd "$PROJECT_PATH" || exit 1

# Copy template structure recursively
cp -r "$TEMPLATE_DIR/"* .
cp -r "$TEMPLATE_DIR/".* . 2>/dev/null || true  # Copy hidden files, ignore errors if none exist

# Rename _claude to .claude (template uses underscore prefix to prevent Claude Code auto-loading)
mv _claude .claude

# Rename .CLAUDE.md to CLAUDE.md (template uses dot prefix to prevent Claude Code auto-loading)
mv .claude/.CLAUDE.md .claude/CLAUDE.md

# Copy bootstrap project config files
cp "$SCRIPT_DIR/../.pre-commit-config.yaml" .pre-commit-config.yaml
cp "$SCRIPT_DIR/../lychee.toml" lychee.toml
cp "$SCRIPT_DIR/../.gitlint" .gitlint

# Substitute variables (portable sed for both Linux and macOS)
sed "s/{{DATE}}/$DATE_TODAY/g" vault/COMPANY_STATE.md > vault/COMPANY_STATE.md.tmp
mv vault/COMPANY_STATE.md.tmp vault/COMPANY_STATE.md

# Create company name file (referenced by CEO skill)
echo "$PROJECT_NAME" > .company_name.txt

# Initialize git (optional)
if command -v git &> /dev/null; then
    if git init -q; then
        git add .
        if ! git commit -q -m "[CEO] Initial framework setup" 2>/dev/null; then
            echo "Note: Git commit skipped (configure git user.name and user.email to enable)"
        fi
    fi
fi

# Install development hooks
echo ""
echo "Installing development hooks..."

# Install pre-commit hooks
if command -v pre-commit &> /dev/null; then
    pre-commit install >/dev/null 2>&1 && echo "✓ pre-commit hooks installed"
else
    echo "⚠ pre-commit not found - install with: pip install pre-commit"
fi

# Install gitlint hook
if command -v gitlint &> /dev/null; then
    gitlint install-hook >/dev/null 2>&1 && echo "✓ gitlint hook installed"
else
    echo "⚠ gitlint not found - install with: uv tool install gitlint-core"
fi

# Generate secrets baseline
if command -v detect-secrets &> /dev/null; then
    detect-secrets scan > .secrets.baseline 2>/dev/null && echo "✓ secrets baseline generated"
else
    echo "⚠ detect-secrets not found"
    echo "  To enable secret scanning, install and run:"
    echo "    pip install detect-secrets"
    echo "    detect-secrets scan > .secrets.baseline"
fi

# Install Obsidian MCP server
if command -v claude &> /dev/null; then
    if claude mcp add-json obsidian --scope local '{"type":"stdio","command":"npx","args":["@mauricio.wolff/mcp-obsidian@latest","./vault"]}' 2>/dev/null; then
        echo "✓ Obsidian MCP server configured"
    else
        echo "⚠ Failed to configure Obsidian MCP server - you may need to run this manually:"
        echo "  claude mcp add-json obsidian --scope local '{\"type\":\"stdio\",\"command\":\"npx\",\"args\":[\"@mauricio.wolff/mcp-obsidian@latest\",\"./vault\"]}'"
    fi
else
    echo "⚠ Claude CLI not found - Obsidian MCP server not configured"
    echo "  Install Claude Code CLI and run:"
    echo "  claude mcp add-json obsidian --scope local '{\"type\":\"stdio\",\"command\":\"npx\",\"args\":[\"@mauricio.wolff/mcp-obsidian@latest\",\"./vault\"]}'"
fi

echo ""
echo "✓ Created $PROJECT_PATH/"
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_PATH"
echo "  2. Edit COMPANY_STATE.md with your startup details"
echo "  3. Edit .claude/CLAUDE.md with your repository and connectors"
echo "  4. Delete [EXAMPLE] files after reviewing them"
echo "  5. Run /company/verify-project to verify your changes"
echo "  6. Run /company/run-ceo to start"
echo ""
