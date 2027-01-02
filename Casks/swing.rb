cask "swing" do
  version "1.0.1"
  sha256 "a6165554e398b4e8ac53ff6f6e4c1742f5f8d65e3c2a4c7dd0ed77fdbe7dd18e"

  url "https://github.com/jshier/swing/releases/download/v#{version}/swing-#{version}.zip"
  name "swing"
  desc "Checks whether hosts answer, with ping's command-line options"
  homepage "https://github.com/jshier/swing"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  binary "swing"
end
