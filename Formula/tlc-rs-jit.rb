class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-jit-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "20eb424872dc2804d19ff302f9774c8e8ca3f53e76933744e129cf0704fe9998"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-jit-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "63e0b69be02e82aa40b3a3c7d4ea9c86e141f4629a0adf68189769aff94b4539"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-jit-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "267c84d04bf968f69c941d4759772d41d0cc5a1fc37e7b643961c52ab6466cf5"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.0/tlc-rs-jit-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33bcdb303dc180537ab3a0fe8c58a4a173323db06064d0547f27be01e91ecb74"
    end
  end

  def install
    bin.install "tlc-rs-jit"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE")
  end

  test do
    output = shell_output("#{bin}/tlc-rs-jit --help-llm general")
    assert_match "tlc-rs", output
  end
end
