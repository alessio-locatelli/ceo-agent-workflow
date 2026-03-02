### Commit Conventions

- Create a new commit or `git revert` instead of `git commit --amend`.
- Update a linter's config or fix the root cause instead of skipping pre-commit hooks (never use `git commit --no-verify` or `SKIP=<hook_name>`).
- Use `git add <path>` to add individual files or folders instead of `git add --all`, `git add .`, or `git add -A`.
- Include the agent name in the commit body, e.g., `[CEO]`, `[engineering]`, `[product]`.
- One logical change per commit.
- Reference task IDs when applicable.
- Conventional commit message example (enforced by the `gitlint` commit-msg hook):

  ```
  docs(metrics): analyze Kubernetes performance

  Summarized cluster resource utilization and identified optimization
  opportunities.

  [CEO]
  ```
