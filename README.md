# jshier/tap

Homebrew casks for [Unwrap](https://github.com/jshier/Unwrap), which expands archives on macOS: ZIP, 7z, RAR, Apple
Archive, `.xip`, tar and its compressors, and more.

| Cask | Installs |
|---|---|
| `unwrap-app` | Unwrap.app, the app that opens archives in place of Archive Utility, and its `unwrap` command-line tool |
| `unwrap` | the `unwrap` command-line tool alone |

```sh
brew install --cask jshier/tap/unwrap-app   # the app and the command-line tool
brew install --cask jshier/tap/unwrap       # the command-line tool alone
```

Install one: the app cask links the tool inside the app into Homebrew's `bin`, so the two conflict.
Both need macOS 27.2 or later on Apple silicon, and both are signed with a Developer ID and notarized by Apple.

The casks are updated by Unwrap's release automation.
