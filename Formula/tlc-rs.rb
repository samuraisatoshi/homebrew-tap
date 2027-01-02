class TlcRs < Formula
  desc "Unified Rust TLA+ TLC model checker with Cranelift JIT, Metal, exact Reals, and ontology/Lean 4"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.11.0/tlc-rs-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "79469cc042138d407a32816e64c4d68d85b7a7cc07a860344d79b2c5cca8a93e"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.11.0/tlc-rs-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "567ff6cee914a72cff08eb95850fe71d7d6d0309e14888069573aea18ce12de1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.11.0/tlc-rs-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ea50b114c2474ee43a527edaacd46a06cf759646e1c1210983f654b0883700a"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.11.0/tlc-rs-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03011fe035aaad88ac0ed875514f55a3ad6986b3a8c0b794350eaf8ab71bf73b"
    end
  end

  def install
    bin.install "tlc-rs"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE")
  end

  test do
    output = shell_output("#{bin}/tlc-rs --help-llm general")
    assert_match "tlc-rs", output
  end
end
