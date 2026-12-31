class TlcRs < Formula
  desc "Unified Rust TLA+ TLC model checker with Cranelift JIT, Metal, exact Reals, and ontology/Lean 4"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.0/tlc-rs-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac735fc93f6b623da1518066885bbf86e4b87ccc9ea88a570e414fce27b29bdd"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.0/tlc-rs-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "d6e1641f68a4ad13bc29ee0097a66015435b34539037a25f24d748dbf027af4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.0/tlc-rs-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ca9f7a639575ac05a2e31fb4f0538152dce16311ae1938b46e00705b1ae043c"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.10.0/tlc-rs-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "399a60591290b6b60081eea8fbc9898f24866d7cb3b65932dc165a7347d86d6f"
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
