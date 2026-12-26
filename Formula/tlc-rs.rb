class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "982674b8e89a8f1a9773f4ec47fa91a5dad541290908a0322f76f4629829e1d8"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "28ea47bb9d2fbde16bab2713bec6e75361244e81117aefd1c0deb768178af826"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d56e3d5083c3c3e77c4bdf07fc16fcb26de10a6e84768aaf9fbd7193018dc05"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b83ff58632fe6182dad0474797bc6a6dea755e6d742f0b796ad165d4806ebada"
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
