cask "unwrap" do
  version "1.4.0"
  sha256 "6b21e4411fcd8365bcf898135e652aa291de6edc5a8fc034d118f7de05abf788"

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
