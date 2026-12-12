# jshier/tap

Homebrew casks for [Unwrap](https://github.com/jshier/Unwrap), which expands archives on macOS: ZIP, 7z, RAR, Apple
Archive, `.xip`, tar and its compressors, and more.

| Cask | Installs |
|---|---|
| `unwrap-app` | Unwrap.app, the app that opens archives in place of Archive Utility |
| `unwrap` | the `unwrap` command-line tool alone |

```sh
brew install --cask jshier/tap/unwrap-app   # the app
brew install --cask jshier/tap/unwrap       # the command-line tool
```

Install either or both. The app has the same tool inside, and its Settings can link it into `/usr/local/bin` instead.
Both need macOS 27.2 or later on Apple silicon, and both are signed with a Developer ID and notarized by Apple.

The casks are updated by Unwrap's release automation.
