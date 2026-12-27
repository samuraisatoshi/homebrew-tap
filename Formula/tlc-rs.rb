class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "ad6836ef5da9873cbb01ad653f2ede0e2f62f3b5549886b68a0da459d733f829"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "e41876e6d00c5b96febe57e933849fc320c3648fd99457a524e8ef1baf2c16d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-v0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0efe70261f948e3632a9f5449331e71ef6fb296902a85e8e6de4a94d11cd001b"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52252a5fdb0aceaf1cbc112cb75aaf2bac6edb42e41cb821f94fea0fbe0e4255"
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
