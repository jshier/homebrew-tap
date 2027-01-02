cask "swerf" do
  version "1.0.1"
  sha256 "16aa045878129205b659a7c31777c0bcbb25aed175b9ba0b343e659220251ebc"

  url "https://github.com/jshier/swerf/releases/download/v#{version}/swerf-#{version}.zip"
  name "swerf"
  desc "Measures network throughput, compatible with iperf3"
  homepage "https://github.com/jshier/swerf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  binary "swerf"
end
