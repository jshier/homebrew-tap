cask "unwrap" do
  version "1.2.1"
  sha256 "96d5e0d3af697dae4384750dbc43df4ed5e803ca33c018ba2db0d0fec25ba319"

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
end
