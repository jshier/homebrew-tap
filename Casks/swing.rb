cask "swing" do
  version "1.0.0"
  sha256 "40c2ca341e0e1f28d9b4dca8f001f0fdc72be5fca2f11308c512da94c020c7fe"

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
