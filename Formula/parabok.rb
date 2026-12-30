class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.2.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.1/parabok-v1.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "c61bc7d21b0a56180e815b5c0267be50e5b7d8c1611581812575bdbabb692a63"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.1/parabok-v1.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "8157eb47ec25824b46a1e66dc42a9668365151faaa94da770de65378c7383d99"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.1/parabok-v1.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ef82081ad20b3266efe8ed09cd696c5f87a7f9807b0262d6443e9f13e409c51"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.1/parabok-v1.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a44a28a5d3120c711d63b80cb3fb74b795fdb3ebbbddbb919a107f547ed9c27d"
    end
  end

  def install
    bin.install "parabok"
    prefix.install "LICENSE"
    prefix.install "NOTICE" if File.exist?("NOTICE")
    prefix.install "THIRD-PARTY-NOTICES" if File.exist?("THIRD-PARTY-NOTICES")
  end

  test do
    output = shell_output("#{bin}/parabok --version")
    assert_match version.to_s, output
  end
end
