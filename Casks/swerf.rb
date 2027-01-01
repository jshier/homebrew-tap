cask "swerf" do
  version "1.0.0"
  sha256 "b0bf12a7138dc525a4ea7c21dc54aa7384a23f36207f91019f09fc8449d04672"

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
