#!/usr/bin/env bash
set -euo pipefail

# upgrade.sh — Upgrade an existing CEO Agent Workflow project
# Usage: ./upgrade.sh <target_directory>
# Copies fresh templates while preserving user-generated content and configurations.

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Helper functions
error() {
    echo -e "${RED}Error: $1${NC}" >&2
    exit 1
}

warning() {
    echo -e "${YELLOW}Warning: $1${NC}"
}

success() {
    echo -e "${GREEN}✓ $1${NC}"
}

info() {
    echo "$1"
}

# Validate arguments
if [ $# -ne 1 ]; then
    error "Usage: $0 <target_directory>"
fi

TARGET_DIR="$1"

# Determine script directory to locate templates
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/templates"

# Validate template directory exists
if [ ! -d "$TEMPLATE_DIR" ]; then
    error "Template directory not found at $TEMPLATE_DIR"
fi

# Validate target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    error "Target directory does not exist: $TARGET_DIR"
fi

# Convert to absolute path
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

info "Upgrading CEO Agent Workflow project at: $TARGET_DIR"
echo ""

# Validate it's a CEO Agent Workflow project
if [ ! -d "$TARGET_DIR/.claude" ]; then
    error "Target directory does not contain .claude/ folder. Is this a CEO Agent Workflow project?"
fi

if [ ! -d "$TARGET_DIR/vault" ]; then
    error "Target directory does not contain vault/ folder. Is this a CEO Agent Workflow project?"
fi

# Check if directory is a git repository
if [ ! -d "$TARGET_DIR/.git" ]; then
    warning "Target directory is not a git repository. Cannot verify clean state."
    read -p "Continue anyway? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    # Check git status is clean
    cd "$TARGET_DIR"
    if ! git diff-index --quiet HEAD -- 2>/dev/null; then
        error "Git working directory is not clean. Please commit or stash changes before upgrading."
    fi
    success "Git working directory is clean"
fi

echo ""
info "The following files will be updated:"
info "  - .claude/agents/*.md (all agent definitions)"
info "  - .claude/skills/**/*.md (all skills)"
info "  - .claude/scripts/**/*.sh (all helper scripts)"
info "  - .claude/rules/git.md"
info "  - .claude/settings.json"
info "  - .claude/CLAUDE.md"
info "  - vault/templates/ (all template files)"
info "  - vault/README.md"
info "  - vault/onboarding/manual.md"
info "  - README.md"
echo ""
info "The following will be preserved (not overwritten):"
info "  - .claude/rules/connectors.md (your connector config)"
info "  - .claude/rules/project-location.md (your project location)"
info "  - vault/COMPANY_STATE.md (your company data)"
info "  - vault/inbox/, incidents/, metrics/, meetings/, org/, roadmap/, specs/, strategy/"
info "  - vault/CEO/, departments/, people/ (agent-generated content)"
info "  - .gitignore, .pre-commit-config.yaml, lychee.toml, .secrets.baseline"
info "  - .git/ (obviously)"
echo ""

read -p "Proceed with upgrade? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    info "Upgrade cancelled."
    exit 0
fi

echo ""
info "Starting upgrade..."
echo ""

# Create temporary directory for selective copying
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Copy templates to temp directory
cp -r "$TEMPLATE_DIR/"* "$TMP_DIR/"
cp -r "$TEMPLATE_DIR/".* "$TMP_DIR/" 2>/dev/null || true

# Rename _claude to .claude (template uses underscore prefix to prevent Claude Code auto-loading)
mv "$TMP_DIR/_claude" "$TMP_DIR/.claude"

# Remove files we don't want to overwrite from temp directory
rm -f "$TMP_DIR/.gitignore"
rm -f "$TMP_DIR/.secrets.baseline"
rm -f "$TMP_DIR/.claude/rules/connectors.md"
rm -f "$TMP_DIR/.claude/rules/project-location.md"

# Remove vault directories we want to preserve
rm -rf "$TMP_DIR/vault/COMPANY_STATE.md"
rm -rf "$TMP_DIR/vault/CEO"
rm -rf "$TMP_DIR/vault/departments"
rm -rf "$TMP_DIR/vault/people"
rm -rf "$TMP_DIR/vault/inbox"
rm -rf "$TMP_DIR/vault/incidents"
rm -rf "$TMP_DIR/vault/metrics"
rm -rf "$TMP_DIR/vault/meetings"
rm -rf "$TMP_DIR/vault/org"
rm -rf "$TMP_DIR/vault/roadmap"
rm -rf "$TMP_DIR/vault/specs"
rm -rf "$TMP_DIR/vault/strategy"

# Warn about directories in the target that no longer exist in the template
info "Checking for stale directories..."
stale_found=false
for target_subdir in "$TARGET_DIR/.claude/"*/; do
    [ -d "$target_subdir" ] || continue
    dirname="$(basename "$target_subdir")"
    if [ ! -d "$TMP_DIR/.claude/$dirname" ]; then
        warning ".claude/$dirname/ exists in target but not in template (renamed or removed upstream?)"
        stale_found=true
    fi
done
if [ "$stale_found" = false ]; then
    success "No stale directories found"
fi
echo ""

# Update .claude/ directory (preserve user files we removed from temp)
info "Updating .claude/ directory..."
rsync -a "$TMP_DIR/.claude/" "$TARGET_DIR/.claude/"

# Rename .CLAUDE.md to CLAUDE.md (template uses dot prefix to prevent auto-loading)
if [ -f "$TARGET_DIR/.claude/.CLAUDE.md" ]; then
    mv "$TARGET_DIR/.claude/.CLAUDE.md" "$TARGET_DIR/.claude/CLAUDE.md"
fi
success ".claude/ updated (preserved connectors.md and project-location.md)"

# Update vault/ selectively
info "Updating vault/templates/..."
mkdir -p "$TARGET_DIR/vault/templates"
rsync -a --delete "$TMP_DIR/vault/templates/" "$TARGET_DIR/vault/templates/"
success "vault/templates/ updated"

if [ -f "$TMP_DIR/vault/README.md" ]; then
    cp "$TMP_DIR/vault/README.md" "$TARGET_DIR/vault/README.md"
    success "vault/README.md updated"
fi

if [ -f "$TMP_DIR/vault/onboarding/manual.md" ]; then
    mkdir -p "$TARGET_DIR/vault/onboarding"
    cp "$TMP_DIR/vault/onboarding/manual.md" "$TARGET_DIR/vault/onboarding/manual.md"
    success "vault/onboarding/manual.md updated"
fi

# Update root README.md
if [ -f "$TMP_DIR/README.md" ]; then
    cp "$TMP_DIR/README.md" "$TARGET_DIR/README.md"
    success "README.md updated"
fi

echo ""
success "Upgrade completed successfully!"
echo ""
info "Next steps:"
info "  1. Review changes with: git diff"
info "  2. Test the updated project: /company/verify-project"
info "  3. Commit if everything works: git add . && git commit -m 'chore: upgrade CEO Agent Workflow framework'"
echo ""
