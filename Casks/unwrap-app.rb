cask "unwrap-app" do
  version "1.1.2"
  sha256 "1740b33fbefbf533756a98b624ca93c775594bbc91c31a703a8e2a8b5583970f"

  url "https://github.com/jshier/Unwrap/releases/download/v#{version}/Unwrap-#{version}.zip"
  name "Unwrap"
  desc "Expands archives in place of Archive Utility"
  homepage "https://github.com/jshier/Unwrap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Unwrap.app"

  uninstall quit: "com.jonshier.Unwrap"

  zap trash: [
    "~/Library/Application Support/Unwrap",
    "~/Library/Caches/com.jonshier.Unwrap",
    "~/Library/HTTPStorages/com.jonshier.Unwrap",
    "~/Library/Preferences/com.jonshier.Unwrap.plist",
    "~/Library/Saved Application State/com.jonshier.Unwrap.savedState",
  ]

  caveats <<~EOS
    Unwrap needs macOS 27.2 or later.

    The app's Settings (Command Line) can link its built-in `unwrap` tool into /usr/local/bin; uninstall it there
    before removing the app, or the link is left behind. To install the tool with Homebrew instead:
      brew install --cask jshier/tap/unwrap
  EOS
end
