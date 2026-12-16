cask "quak-review" do
  version "0.1.0-beta.3"
  sha256 "d3480b273526981a00a8c977aa85e0a5c4776e998af7d71191f89764de563c15"

  url "https://github.com/abelfubu/quak/releases/download/v#{version}/quak-review_#{version}_aarch64.dmg"
  name "Quak Review"
  desc "Keyboard-first GitHub and agent review"
  homepage "https://github.com/abelfubu/quak"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Quak Review.app"
end
