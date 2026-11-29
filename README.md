# coderhs/homebrew-tap

Homebrew packages for my projects.

```sh
brew install --cask coderhs/tap/muster   # Muster: a kanban board of coding-agent sessions (macOS)
brew install coderhs/tap/ramchk          # ramchk: see which apps eat your RAM (macOS, Linux)
```

`brew upgrade` keeps them up to date. Each project's release workflow updates its file
here when a new version is published:

| Package | Source | File |
| --- | --- | --- |
| [Muster](https://github.com/coderhs/muster) | `.github/workflows/homebrew.yml` | `Casks/muster.rb` |
| [ramchk](https://github.com/coderhs/ramchk) | `.github/workflows/release.yml` | `Formula/ramchk.rb` |
