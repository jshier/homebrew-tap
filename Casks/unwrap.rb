cask "unwrap" do
  version "1.7.1"
  sha256 "0763fcb008b200b23db362a1ea5fabda01cd723298f4a298b8311a9be5f5432e"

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
