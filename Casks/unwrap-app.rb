cask "unwrap-app" do
  version "1.7.1"
  sha256 "5d9e621ef81b39df0e90b049d6b536872064d4b7da4b6d86155801146b3b2f87"

  url "https://github.com/jshier/Unwrap/releases/download/v#{version}/Unwrap-#{version}.zip"
  name "Unwrap"
  desc "Expands archives in place of Archive Utility"
  homepage "https://github.com/jshier/Unwrap"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "unwrap"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Unwrap.app"
  binary "#{appdir}/Unwrap.app/Contents/Helpers/unwrap"

  uninstall quit: "com.jonshier.Unwrap"

  zap trash: [
    "~/Library/Application Support/Unwrap",
    "~/Library/Caches/com.jonshier.Unwrap",
    "~/Library/HTTPStorages/com.jonshier.Unwrap",
    "~/Library/Preferences/com.jonshier.Unwrap.plist",
    "~/Library/Saved Application State/com.jonshier.Unwrap.savedState",
  ]

  caveats "Unwrap's `unwrap` command-line tool is linked into Homebrew's bin."
end
