class TlcRs < Formula
  desc "Unified Rust TLA+ TLC model checker with Cranelift JIT, Metal, exact Reals, and ontology/Lean 4"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.0/tlc-rs-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "d676f3f102d174298f849c39f012d189ecc21624d6aad2cca85eb0d64f685ff8"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.0/tlc-rs-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "08fbd00a1e967943ef4c2ad2b9fba9e694e9447a9d13175a1f507d01727493d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.0/tlc-rs-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90bf2e24a349d720183dd17b10f98c596b00e0ce4daf0597805491bc4455bc75"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.0/tlc-rs-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6206bce82330345088ddfb205455dec5687e5fc84af649a4233534f27ec06ae"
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
