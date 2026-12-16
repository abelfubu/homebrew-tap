cask "quak-db" do
  version "0.1.0-beta.4"
  sha256 "4c0a811741ffd07512c2a83b30bd918be1061792024159c08c8d0c1fa34ba905"

  url "https://github.com/abelfubu/quak/releases/download/v#{version}/quak-db_#{version}_aarch64.dmg"
  name "Quak DB"
  desc "Keyboard-first PostgreSQL client"
  homepage "https://github.com/abelfubu/quak"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Quak DB.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Quak DB.app"], must_succeed: false
  end
end
