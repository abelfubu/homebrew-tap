cask "quak-gh" do
  version "0.1.0-beta.3"
  sha256 "754d8cb85ea99d9083734ee5c8beaceb9786896832d71d7b3a80cd27d151895f"

  url "https://github.com/abelfubu/quak/releases/download/v#{version}/quak-gh_#{version}_aarch64.dmg"
  name "Quak GH"
  desc "Keyboard-first GitHub inbox"
  homepage "https://github.com/abelfubu/quak"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Quak GH.app"
end
