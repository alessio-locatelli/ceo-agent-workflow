## Connectors

Agents fetch live business data via the following connectors. Configure only what you use.

Suggested connector documentation format:

- What to use (CLI command name / MCP / API URL)
- [Optional] One or two frequently used command examples (but don't teach the AI what it already knows; keep this brief—use Agent Skills to extend Claude’s capabilities)
- [Optional] Your project‑specific details that are required when interacting with a service (e.g., project ID or name, region)

### Code Hosting

#### GitHub

- CLI: `gh`
- Usage: `gh issue list --repo OWNER/REPO`, `gh pr list --repo OWNER/REPO`

#### GitLab

- CLI: `glab`
- Project `OWNER/REPO` or `GROUP/NAMESPACE/REPO`.

**IMPORTANT**:

- Use the relevant skill for guidance on GitLab CLI operations. This skill helps you construct correct `glab` commands.
- For operations not available as direct `glab` subcommands (e.g., searching issues with complex filters), use `glab api` to call the GitLab REST or GraphQL API directly.

### Issue Tracking

#### GitHub Issues

- Via `gh issue list --repo OWNER/REPO`, `gh issue create --repo OWNER/REPO`

#### GitLab Issues

Usage examples:

```bash
# List project issues (by default, this shows only open issues).
# The `--repo` flag can use either the `OWNER/REPO` or `GROUP/NAMESPACE/REPO` format.
# It also accepts a full URL or a Git URL.
glab issue list --repo="[HOST/]OWNER/[NAMESPACE/]REPO"

# List group issues (by default, this shows only open issues).
glab issue list --group="group/namespace"

# Show issue comments and activities.
glab issue view --repo="[HOST/]OWNER/[NAMESPACE/]REPO" <id> --comments
```

#### Linear

- CLI: `linear` (if available)
- MCP: Linear MCP server
- API: GraphQL at https://api.linear.app/graphql

#### Jira

- CLI: `jira-cli`
- API: REST API with token auth

### Documentation & Knowledge

#### Notion

- MCP: Notion MCP server
- API: https://api.notion.com/v1/

#### Obsidian

- MCP: https://mcp-obsidian.org/
- Local vault path: /path/to/vault

#### Confluence

- API: REST API with token auth

### Communication

#### Slack

- MCP: Slack MCP server
- CLI: `slack-cli` (if available)

#### Discord

- MCP: Discord MCP server
- Bot token required

### Cloud & Infrastructure

#### AWS

- CLI: `aws`
- Auth: `aws configure`
- Usage: `aws s3 ls`, `aws ec2 describe-instances`

#### GCP

- CLI: `gcloud`
- `PROJECT_ID`: [EXAMPLE]
- Usage example: `gcloud --project=PROJECT_ID <COMMAND>`

#### Vercel

- CLI: `vercel`
- Usage: `vercel ls`, `vercel deploy`

### Monitoring & Observability

#### Datadog

- CLI: `dogshell`
- API: https://api.datadoghq.com/

#### Sentry

- CLI: `sentry-cli`
- API: https://sentry.io/api/

### Finance & Billing

#### Stripe

- CLI: `stripe`
- Usage: `stripe charges list`, `stripe balance`

#### QuickBooks

- API: OAuth2 + REST API

### Time Tracking

#### Toggl

- API: <URL>
- CLI: `toggl` (third-party)

#### Clockify

- API: https://api.clockify.me/api/v1/

### Analytics

#### Mixpanel

- API: https://mixpanel.com/api/
- Export: `mixpanel-utils`

#### Amplitude

- API: <amplitude.com API URL, MCP, or CLI>

#### PostHog

- API: <posthog.com API URL, MCP, or CLI>
- Self-hosted: YOUR_POSTHOG_URL/api/

### Local repositories

#### `all-repos-find-files [options] PATTERN`

Similar to a distributed `git ls-files | grep -P PATTERN`.

Arguments:

- `PATTERN`: the [python regex](https://docs.python.org/3/library/re.html) to match.

Options:

- `--repos-with-matches`: only print repositories with matches.

Sample invocations:

- `all-repos-find-files --config-file ~/all-repos.json setup.py`: find all `setup.py` files.
- `all-repos-find-files --config-file ~/all-repos.json --repos setup.py`: find all repositories containing a `setup.py`.

#### `all-repos-grep [options] [GIT_GREP_OPTIONS]`

Similar to a distributed `git grep ...`.

Options:

- `--repos-with-matches`: only print repositories with matches.
- `GIT_GREP_OPTIONS`: additional arguments will be passed on to `git grep`. See `git grep --help` for available options.

Sample invocations:

- `all-repos-grep --config-file ~/all-repos.json pre-commit -- 'requirements*.txt'`: find all repositories which have `pre-commit` listed in a requirements file.
- `all-repos-grep --config-file ~/all-repos.json -L six -- setup.py`: find setup.py files which do not contain `six`.
