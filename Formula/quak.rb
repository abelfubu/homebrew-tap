class Quak < Formula
  desc "Command-line launcher for the Quak macOS apps"
  homepage "https://github.com/abelfubu/quak"
  url "https://github.com/abelfubu/quak/releases/download/v0.1.0-beta.3/quak"
  version "0.1.0-beta.3"
  sha256 "0bc2bd6012e12597d3392833401b5990b36b9acf7a2d0e513c881382ed986d49"
  license "MIT"

  depends_on :macos
  depends_on "node"

  resource "quakdb" do
    url "https://github.com/abelfubu/quak/releases/download/v0.1.0-beta.3/quakdb"
    sha256 "7f0223ec8bd13f119b3455bc99f8282f2b137fce0c6db39ccac231941f136256"
  end

  def install
    bin.install "quak"
    resource("quakdb").stage { bin.install "quakdb" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quak version")
    assert_match "Query quak-db connections", shell_output("#{bin}/quakdb --help")
  end
end
