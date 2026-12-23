# Alountk's Homebrew tap

```sh
brew install --cask alountk/tap/opencrown
```

Homebrew 6 and later asks you to trust taps that are not official. Installing by the full name above trusts this cask. If you ran `brew tap alountk/tap` first, also run `brew trust --cask alountk/tap/opencrown`.

| Cask | App | Notes |
|---|---|---|
| `opencrown` | [OpenCrown](https://github.com/Alountk/OpenCrown-MAC) | Apple Silicon, macOS 14 or later. Not notarized: macOS blocks the first open (15 and later: System Settings > Privacy & Security > Open Anyway; 14: right click > Open). Needs your own copy of the game. |

Casks update automatically from each app's latest GitHub release (`.github/workflows/bump-cask.yml`).
