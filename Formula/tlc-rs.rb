class TlcRs < Formula
  desc "Unified Rust TLA+ TLC model checker with Cranelift JIT, Metal, exact Reals, and ontology/Lean 4"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.1/tlc-rs-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "246076835f1194e641812be877a248ea60c94dbad3b8c02ff3332bb6ff092841"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.1/tlc-rs-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "e52f4768bf9932c01b4f5e32279356a740eea674f1f3e11420681682db9b8af8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.1/tlc-rs-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1dafac5b30e8a4238d00e3a287c315d76afa4f075702d0c0c0ec7c78741a4764"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.1/tlc-rs-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce8e33a901d06db91b7120d3537d354475004c108b9e766567f8604a3975ee72"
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
