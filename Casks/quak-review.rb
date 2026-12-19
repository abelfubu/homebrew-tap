cask "quak-review" do
  version "0.1.0-beta.6"
  sha256 "192eff74e454a7f93465bc09f93db4bc60dde64080af57bb73f35a8f33423a44"

  url "https://github.com/abelfubu/quak/releases/download/v#{version}/quak-review_#{version}_aarch64.dmg"
  name "Quak Review"
  desc "Keyboard-first GitHub and agent review"
  homepage "https://github.com/abelfubu/quak"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Quak Review.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Quak Review.app"], must_succeed: false
  end
end
