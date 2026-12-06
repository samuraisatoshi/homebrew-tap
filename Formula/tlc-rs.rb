class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.1.0/tlc-rs-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "13375e813a7a0c17fd652d43ea5d4d07a534c919c159e5e81c6603d872eee1d2"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.1.0/tlc-rs-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "74c1be6566fee4c046f740e43ca0ec368f379644baefe1e3d19a1bee93405c12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.1.0/tlc-rs-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdd0b2b6b808514bf416912375ca41d10209775ae0c3ed1554d74876d6811f23"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.1.0/tlc-rs-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f58e7fc9c9e88d72e89ae0932a80feb2684cc2d0e754cff31edca4d41d4fd50"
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
