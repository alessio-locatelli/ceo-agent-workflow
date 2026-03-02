## Lychee Linter Troubleshooting

### Lychee shows an error for a valid link

If a local path or a remote URL is definitely valid but the Lychee linter reports an error or warning for it, add the link to the `exclude` section in `lychee.toml`. Include a short comment explaining why this link is valid and should be excluded from linting.
