# chengffei/homebrew-tap

Homebrew casks for my Mac apps.

```sh
brew tap chengffei/tap
brew trust chengffei/tap   # Homebrew 7 asks once for third-party taps
brew install --cask leaf   # or clip, uptick
```

| Cask | App |
|---|---|
| `clip` | [Clip](https://chengffei.github.io/clip/), menu bar screenshots, recording and OCR, with a built-in MCP server |
| `leaf` | [Leaf](https://chengffei.github.io/leaf/), a small native ebook reader |
| `uptick` | [Uptick](https://chengffei.github.io/uptick/), an open-source app updater that verifies each download before installing |

Casks point at the GitHub release DMGs and verify their SHA-256. The apps aren't notarized: after installing, open the app once, then allow it in System Settings › Privacy & Security.
