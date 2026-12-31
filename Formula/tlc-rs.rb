class TlcRs < Formula
  desc "Unified Rust TLA+ TLC model checker with Cranelift JIT, Metal, exact Reals, and ontology/Lean 4"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.1/tlc-rs-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "5d2616e314aa1cebf90c9fb0ed875f4aba0ac5e7805c042d3653ef2ac9fe2029"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.1/tlc-rs-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "38e40ef8ffc5cd77c8959b9a63a71d2710bc08ab1cc459f50b45edc9760df3b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.1/tlc-rs-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bc0bdd162d9d33fa7928345c9d414a3a682f4f8f921dc6f6746de6e39349f63"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.1/tlc-rs-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16aade3d21ae2fedab9f02c11b838ce483a44047e9cbdd906d7df783f47160d9"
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
