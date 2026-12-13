cask "unwrap" do
  version "1.2.0"
  sha256 "3450261680da38b83c8155512cae79a84d99686070c7df62c65e50e6b505d560"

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
