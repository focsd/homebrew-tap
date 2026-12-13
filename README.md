# homebrew-tap

Homebrew tap of focsd.

```bash
brew tap focsd/tap
brew install backfill      # or: brew install focsd/tap/backfill
backfill install           # once: hooks into Claude Code and Codex
```

Formulae: `backfill` (https://github.com/focsd/backfill). Support: support@focsd.com

The formula installs the PyPI source archive of the current release (0.4.0, Apache-2.0). `pipx install backfill` or `uv tool install backfill` work as well.

After `brew upgrade backfill`, run `backfill install` once more to refresh the hooks' copy in `~/.backfill/`.
