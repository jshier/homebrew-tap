cask "unwrap" do
  version "1.3.2"
  sha256 "768d6f5613d9967cbebd4de2a728b1bcfa5dfea9ce717a9b97a2a12a3b6f76c6"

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
