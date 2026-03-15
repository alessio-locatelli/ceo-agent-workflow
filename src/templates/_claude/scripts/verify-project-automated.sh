#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# verify-project-automated.sh — Automated validation checks for CEO Agent Workflow
# ==============================================================================
# This script performs automated structural and syntax validation.
# It's called by the verify-project slash command but can also run standalone.
#
# Exit codes:
#   0 = All checks passed
#   1 = Critical errors found
#   2 = Warnings found (non-critical)
# ==============================================================================

ERRORS=0
WARNINGS=0

# Color codes for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

error() {
    echo -e "${RED}[ERROR]${NC} $1"
    ERRORS=$((ERRORS + 1))
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
    WARNINGS=$((WARNINGS + 1))
}

success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

header() {
    echo ""
    echo "=========================================="
    echo "$1"
    echo "=========================================="
}

# ==============================================================================
# 1. Check required directory structure
# ==============================================================================
header "Checking Directory Structure"

REQUIRED_DIRS=(
    ".claude/agents"
    ".claude/skills/run-ceo"
    ".claude/skills/verify-project"
    "vault/CEO"
    "vault/departments/engineering"
    "vault/departments/product"
    "vault/departments/ops"
    "vault/departments/growth"
    "vault/inbox"
    "vault/metrics"
    "vault/specs"
    "vault/templates"
)

for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        success "Directory exists: $dir"
    else
        error "Missing directory: $dir"
    fi
done

# ==============================================================================
# 2. Check required files exist
# ==============================================================================
header "Checking Required Files"

REQUIRED_FILES=(
    "vault/COMPANY_STATE.md"
    ".claude/CLAUDE.md"
    ".claude/skills/run-ceo/SKILL.md"
    ".company_name.txt"
    ".claude/agents/engineering.md"
    ".claude/agents/product.md"
    ".claude/agents/ops.md"
    ".claude/agents/growth.md"
    "vault/departments/engineering/STATUS.md"
    "vault/departments/product/STATUS.md"
    "vault/departments/ops/STATUS.md"
    "vault/departments/growth/STATUS.md"
    "vault/inbox/FROM_AGENTS.md"
    "vault/inbox/FROM_HUMANS.md"
    "vault/templates/task-template.md"
    "README.md"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        success "File exists: $file"
    else
        error "Missing file: $file"
    fi
done

# ==============================================================================
# 2.5. Check company name is configured
# ==============================================================================
header "Checking Company Name Configuration"

if [ -f ".company_name.txt" ]; then
    COMPANY_NAME=$(cat .company_name.txt | tr -d '[:space:]')
    if [ -z "$COMPANY_NAME" ]; then
        error ".company_name.txt is empty - please add your company name"
    elif [[ "$COMPANY_NAME" =~ ^(my-startup|test-project|example|demo|placeholder|your-company|company-name)$ ]]; then
        warning ".company_name.txt contains a placeholder name: '$COMPANY_NAME'"
        echo "  Please update it with your actual company name"
    else
        success "Company name configured: $COMPANY_NAME"
    fi
fi

# ==============================================================================
# 3. Check for placeholder text that MUST be replaced
# ==============================================================================
header "Checking for Placeholder Text"

CRITICAL_PLACEHOLDERS=(
    "YOUR_ORG"
    "YOUR_REPO"
    "YOUR_COMPANY"
    "YOUR_PRODUCT"
    "REPLACE_ME"
    "TODO:"
    "FIXME:"
    "/path/to/local/clone"
    "your-github-org"
    "your-linear-workspace"
    "your-slack-workspace"
)

for placeholder in "${CRITICAL_PLACEHOLDERS[@]}"; do
    # Check in key configuration files
    if grep -r "$placeholder" vault/COMPANY_STATE.md .claude/CLAUDE.md 2>/dev/null | grep -v "^Binary" > /dev/null; then
        error "Found placeholder '$placeholder' in configuration files"
        grep -n "$placeholder" vault/COMPANY_STATE.md .claude/CLAUDE.md 2>/dev/null | head -3
    fi
done

# ==============================================================================
# 4. Check for example content that should be removed
# ==============================================================================
header "Checking for Example Content"

# Check for files with [EXAMPLE] in the name
shopt -s nullglob
example_files=(vault/specs/*\[EXAMPLE\]*)
if [ ${#example_files[@]} -gt 0 ]; then
    warning "Found example specs that should be deleted:"
    printf '%s\n' "${example_files[@]}"
fi

# Check for files starting with example-
example_prefix_files=(vault/specs/example-*.md)
if [ ${#example_prefix_files[@]} -gt 0 ]; then
    warning "Found example specs that should be deleted:"
    printf '%s\n' "${example_prefix_files[@]}"
fi
shopt -u nullglob

# Check for [EXAMPLE] markers in status files
for file in vault/departments/*/STATUS.md; do
    if [ -f "$file" ] && grep -q "\[EXAMPLE\]" "$file"; then
        warning "Found [EXAMPLE] content in $file"
    fi
done

# ==============================================================================
# 5. Validate agent definition files have required frontmatter
# ==============================================================================
header "Validating Agent Definitions"

for agent_file in .claude/agents/*.md; do
    if [ -f "$agent_file" ]; then
        # Check for name field
        if ! grep -q "^name:" "$agent_file"; then
            error "Missing 'name:' field in $agent_file"
        fi

        # Check for description field
        if ! grep -q "^description:" "$agent_file"; then
            error "Missing 'description:' field in $agent_file"
        fi

        # Basic YAML syntax check (very simple)
        if head -n 20 "$agent_file" | grep -q "^---" && ! sed -n '/^---$/,/^---$/p' "$agent_file" | tail -n +2 | head -n -1 | grep -q "^[a-z_-]*:"; then
            warning "Possible YAML syntax issue in $agent_file frontmatter"
        fi
    fi
done

# ==============================================================================
# 6. Check slash command has required frontmatter
# ==============================================================================
header "Validating Skills"

if [ -f ".claude/skills/run-ceo/SKILL.md" ]; then
    if ! grep -q "^allowed-tools:" ".claude/skills/run-ceo/SKILL.md"; then
        error "Missing 'allowed-tools:' in run-ceo/SKILL.md"
    fi
    if ! grep -q "^description:" ".claude/skills/run-ceo/SKILL.md"; then
        error "Missing 'description:' in run-ceo/SKILL.md"
    fi
else
    error "Missing slash command: .claude/skills/run-ceo/SKILL.md"
fi

# ==============================================================================
# 7. Check for reasonable budget values
# ==============================================================================
header "Checking Budget Configuration"

if [ -f "vault/COMPANY_STATE.md" ]; then
    # Check if budget still has obvious placeholder values
    if grep -q "\$10,000" "vault/COMPANY_STATE.md" && grep -q "\$8,000" "vault/COMPANY_STATE.md"; then
        warning "Budget appears to have default values (10k/8k) - verify these are correct"
    fi

    # Check for zero or missing runway
    if grep -qi "runway:.*0 months" "vault/COMPANY_STATE.md"; then
        warning "Runway is set to 0 months"
    fi
fi

# ==============================================================================
# 8. Check repository paths are configured
# ==============================================================================
header "Checking Repository Configuration"

if [ -f ".claude/CLAUDE.md" ]; then
    if grep -q "github.com/YOUR_ORG" ".claude/CLAUDE.md"; then
        error "GitHub repository URL not configured"
    fi

    if grep -q "/path/to/local/clone" ".claude/CLAUDE.md"; then
        error "Local repository path not configured"
    fi
fi

# ==============================================================================
# 9. Check git repository status
# ==============================================================================
header "Checking Git Status"

if command -v git &> /dev/null; then
    if git rev-parse --git-dir > /dev/null 2>&1; then
        success "Git repository initialized"

        # Check for uncommitted changes
        if ! git diff-index --quiet HEAD -- 2>/dev/null; then
            warning "Uncommitted changes in repository"
        fi

        # Check if remote is configured
        if ! git remote -v | grep -q origin; then
            warning "No git remote 'origin' configured"
        fi
    else
        warning "Not a git repository (consider running 'git init')"
    fi
else
    warning "Git not installed - cannot check repository status"
fi

# ==============================================================================
# 10. Check file permissions
# ==============================================================================
header "Checking File Permissions"

if [ -f ".claude/scripts/verify-project-automated.sh" ] && [ ! -x ".claude/scripts/verify-project-automated.sh" ]; then
    warning ".claude/scripts/verify-project-automated.sh is not executable"
fi

# ==============================================================================
# 11. Check for overly large files that could cause context issues
# ==============================================================================
header "Checking for Context Bloat"

LARGE_FILE_THRESHOLD=2000  # lines

find . -name "*.md" -type f | while read -r file; do
    line_count=$(wc -l < "$file" 2>/dev/null || echo 0)
    if [ "$line_count" -gt "$LARGE_FILE_THRESHOLD" ]; then
        warning "Large file detected (${line_count} lines): $file"
        echo "  Consider moving bulk data to separate storage and using references"
    fi
done

# Check COMPANY_STATE.md specifically
if [ -f "vault/COMPANY_STATE.md" ]; then
    line_count=$(wc -l < "vault/COMPANY_STATE.md")
    if [ "$line_count" -gt 500 ]; then
        warning "vault/COMPANY_STATE.md has $line_count lines - consider using progressive disclosure"
    fi
fi

# ==============================================================================
# 12. Check for consistent date formats
# ==============================================================================
header "Checking Date Consistency"

# Look for old placeholder dates (e.g., 2024-01-15 from the template)
if grep -r "2024-01-15" . --include="*.md" 2>/dev/null | grep -v "^Binary" > /dev/null; then
    warning "Found old template date (2024-01-15) in files:"
    grep -l "2024-01-15" . -r --include="*.md" 2>/dev/null | head -3
fi

# ==============================================================================
# 13. Verify Git
# ==============================================================================

# Function to check a git config
check_git_config() {
  local key=$1
  local message=$2

  if ! git config --get "$key" &> /dev/null; then
    echo "⚠️  $message"
  fi
}

# Check if commit signing is enabled
gpg_sign=$(git config --get commit.gpgsign || true)

if [[ "$gpg_sign" == "true" ]]; then
  check_git_config "user.signingkey" "Git commit signing is enabled but 'user.signingkey' is not set. Run: git config --global user.signingkey <key>"
fi

# Always check user.name and user.email
check_git_config "user.name" "Git user.name is not set. Run: git config --global user.name \"Your Name\""
check_git_config "user.email" "Git user.email is not set. Run: git config --global user.email \"you@example.com\""

# ==============================================================================
# Summary
# ==============================================================================
header "Validation Summary"

if [ $ERRORS -eq 0 ]; then
    if [ $WARNINGS -eq 0 ]; then
        echo -e "${GREEN}✓ All automated checks passed!${NC}"
    else
        echo -e "${YELLOW}⚠ Found $WARNINGS warning(s)${NC}"
        echo "Review warnings above. These may be intentional."
    fi
    exit 0
else
    echo -e "${RED}✗ Found $ERRORS error(s) and $WARNINGS warning(s)${NC}"
    echo "Please fix errors before running the CEO agent."
    exit 1
fi
