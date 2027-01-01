cask "swurl" do
  version "1.0.0"
  sha256 "b3cd20dc26d7cca257278cbe97955e5ae74cd92add50fb091ada0ad564e4d9f4"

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
