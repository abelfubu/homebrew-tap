cask "azterm" do
  version "0.2.0"
  sha256 "6cecbef9e27007e0d929d536e96edd9ca74cb0a5972015c56678c882400ffd2e"

  url "https://github.com/abelfubu/azterm/releases/download/v#{version}/Azterm-#{version}.zip"
  name "azterm"
  desc "Keyboard-first Azure resource explorer"
  homepage "https://github.com/abelfubu/azterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on cask: "azure-cli"
  depends_on :macos

  app "azterm.app"

  # The release build is ad-hoc signed and not notarized. Remove the
  # quarantine flag so Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/azterm.app"]
  end

  zap trash: "~/Library/Application Support/com.abelfubu.az-moscle"
end
