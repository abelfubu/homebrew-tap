cask "quak-review" do
  version "0.1.0-beta.4"
  sha256 "b2539ada813b28f4d80f5b7fb2a7a7e12fecd27f559baefb14620412c9e7fa2f"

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
