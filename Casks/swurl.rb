cask "swurl" do
  version "1.0.1"
  sha256 "9a83d712b636a0b7ec6e98272e7b00e801e800d91f57403b012ca4993ffa700d"

  url "https://github.com/jshier/swurl/releases/download/v#{version}/swurl-#{version}.zip"
  name "swurl"
  desc "Transfers data by HTTP, with curl's command-line options"
  homepage "https://github.com/jshier/swurl"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  binary "swurl"
  bash_completion "completions/swurl.bash"
  zsh_completion "completions/_swurl"
  fish_completion "completions/swurl.fish"
end
