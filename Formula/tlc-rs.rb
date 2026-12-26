class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "ccd43c2e3bf4ac7247ba83d0c258980f2761519bac9a0e8f396256eec4e77154"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "c4c6828da26029956f197f8bdc77d86d67ce070c2f4361978de4409833f98e1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8765284b2d2dbe5e68de608f03841741ded428384bc48c84cf357adbf52fa2b"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb3049531c747cecc1ed7402e91159b8abd73a13421299f94905be825de83213"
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
