class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.1/tlc-rs-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "6313f46af8142f2abb45d04613cf272bca5cefffa9ae333b01d8a03ba2ffca28"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.1/tlc-rs-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "89bf1b4bb336bf4c92432d9c04f4730df380b0efb0c4df9639e18f5696a9a107"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.1/tlc-rs-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b2db20f158602b6597808f0f1ac6fbb43cfb6357a05a06f3c4446b57721c475"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.1/tlc-rs-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0400c836c160fadaa3db9c331948a63d882ed2803f1bcf52c26591af1b4c005e"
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
