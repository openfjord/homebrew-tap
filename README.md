# OpenFjord Homebrew tap

Homebrew formulas for OpenFjord's command-line tools.

## Install a tool

```bash
brew install openfjord/tap/<tool>
```

Homebrew adds this tap the first time you install from it.

## Upgrade a tool

Update the tap first, so that Homebrew sees the new release:

```bash
brew update && brew upgrade openfjord/tap/<tool>
```

`brew info openfjord/tap/<tool>` shows the release that your copy of the tap
offers. If it is older than the newest release, run `brew update`.

## Tools

| Tool | What it does | Install |
|---|---|---|
| [`of-lang`](https://github.com/openfjord/of-lang) | Checks packages written in the OpenFjord modeling language, runs their rules and tests | `brew install openfjord/tap/of-lang` |

Add `--HEAD` to install the latest source from `main` in place of the latest
release.
