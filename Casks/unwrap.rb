cask "unwrap" do
  version "1.1.2"
  sha256 "df986c3642778c925b3ead3220789978b884fc0aaa33229bf59ebb35d97f9464"

  url "https://github.com/jshier/Unwrap/releases/download/v#{version}/unwrap-cli-#{version}.zip"
  name "unwrap"
  desc "Command-line tool to expand, extract, list, and verify archives"
  homepage "https://github.com/jshier/Unwrap"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "unwrap-app"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  binary "unwrap"

  caveats "unwrap needs macOS 27.2 or later."
end
