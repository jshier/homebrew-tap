cask "unwrap-app" do
  version "1.7.2"
  sha256 "af2adb93e4c252049ce418c32292eebb173ed3444f2fa87dcd2389e84d17758c"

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
