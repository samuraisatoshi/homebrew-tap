class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "6c09226b32687a979200c8f19f270d7cb4f2254645e86a0d5491fb80dd2e49f4"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb212fd58fa439d7fb96b58ad20bf9943eac64b01325ee1d1f43797d3eb247d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f390e03e953b0753b85b6ee8f75594dfde81e80198605e747a2a4453d570a158"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9e4d9b5c480f0dec1a81ab89193f1e38ce0adf326c4beff23088066e288cc9b"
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
