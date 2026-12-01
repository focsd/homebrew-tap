# homebrew-tap

Homebrew tap of focsd.

```bash
brew tap focsd/tap
brew install backfill      # or: brew install focsd/tap/backfill
backfill install           # once: hooks into Claude Code and Codex
```

Formulae: `backfill` (https://github.com/focsd/backfill). Support: support@focsd.com

**Status: pre-release.** The formula installs from the PyPI source archive, which does not exist before the first release, so `brew install backfill`
fails until then (its `sha256` is still a placeholder). Install with `pipx install git+https://github.com/focsd/backfill` meanwhile.

After `brew upgrade backfill`, run `backfill install` once more to refresh the hooks' copy in `~/.backfill/`.
