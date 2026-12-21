# chengffei/homebrew-tap

Homebrew casks for my Mac apps.

```sh
brew tap chengffei/tap
brew trust chengffei/tap   # Homebrew 7 asks once for third-party taps
brew install --cask leaf   # or clip, uptick, nib, rill, winnow
```

| Cask | App |
|---|---|
| `clip` | [Clip](https://chengffei.github.io/clip/), menu bar screenshots, recording and OCR, with a built-in MCP server |
| `leaf` | [Leaf](https://chengffei.github.io/leaf/), a small native ebook reader |
| `uptick` | [Uptick](https://chengffei.github.io/uptick/), an open-source app updater that verifies each download before installing |
| `nib` | [Nib](https://chengffei.github.io/nib/), a Markdown reader and editor with a terminal beside it for AI coding agents |
| `rill` | [Rill](https://chengffei.github.io/rill/), a menu bar power and energy monitor for MacBook |
| `winnow` | [Winnow](https://chengffei.github.io/winnow/), duplicate file and folder cleanup, also on network drives |

Casks point at the GitHub release DMGs and verify their SHA-256. The apps aren't notarized: after installing, open the app once, then allow it in System Settings › Privacy & Security.
