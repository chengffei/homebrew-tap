# chengffei/homebrew-tap

Homebrew casks for my Mac apps.

```sh
brew tap chengffei/tap
brew trust chengffei/tap   # Homebrew 7 asks once for third-party taps
brew install --cask leaf
```

| Cask | App |
|---|---|
| `leaf` | [Leaf](https://chengffei.github.io/leaf/), a small native ebook reader |

Casks point at the GitHub release DMGs and verify their SHA-256. The apps aren't notarized: after installing, open the app once, then allow it in System Settings › Privacy & Security.
