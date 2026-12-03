cask "azterm" do
  version "0.1.0"
  sha256 "45272cb4599c39f11bd399710ed6b02e4c5421bb10966027bc57af0df6ed2232"

  url "https://github.com/abelfubu/azterm/releases/download/v#{version}/Azterm-#{version}.zip"
  name "azterm"
  desc "Keyboard-first Azure resource explorer"
  homepage "https://github.com/abelfubu/azterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "azure-cli"
  depends_on :macos

  app "azterm.app"

  zap trash: "~/Library/Application Support/com.abelfubu.az-moscle"
end
