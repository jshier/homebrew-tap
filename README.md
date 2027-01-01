# jshier/tap

Homebrew casks for macOS programs written in Swift: [Unwrap](https://github.com/jshier/Unwrap), which expands archives, and the
command-line tools [swurl](https://github.com/jshier/swurl), [swerf](https://github.com/jshier/swerf), and
[swing](https://github.com/jshier/swing), which are curl, iperf3, and ping in Swift.

| Cask | Installs |
|---|---|
| `unwrap-app` | Unwrap.app, the app that opens archives in place of Archive Utility, and its `unwrap` command-line tool |
| `unwrap` | the `unwrap` command-line tool alone |
| `swurl` | `swurl`, a curl with HTTP/1.1, HTTP/2, and HTTP/3, and its shell completions |
| `swerf` | `swerf`, which measures networks and speaks iperf3's protocol |
| `swing` | `swing`, macOS' ping, for IPv4 and IPv6 |

```sh
brew install --cask jshier/tap/unwrap-app   # the app and the command-line tool
brew install --cask jshier/tap/unwrap       # the command-line tool alone
brew install --cask jshier/tap/swurl
brew install --cask jshier/tap/swerf
brew install --cask jshier/tap/swing
```

Of `unwrap-app` and `unwrap` install one: the app cask links the tool inside the app into Homebrew's `bin`, so the two conflict.
Unwrap needs macOS 27.2 or later on Apple silicon, the other tools macOS 27. All are signed with a Developer ID and notarized by Apple.

`brew upgrade --cask` brings new versions. The casks are updated by the programs' release automation.
