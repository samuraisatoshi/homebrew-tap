class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-jit-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce84ddf33065fc99b589ed640fe8b06a5d0a4f932f41ee7e6e983a5c07442de8"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-jit-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "8fac63f0f234529b3c4d3235f198c0a1beaedec7607a31b943b64d04f8475e68"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-jit-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f6fb4811d521020b24f26e4dc1a2b126d49c43ff3c2cbafd315df3078b9cd4e"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-jit-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ceb375c886e9fd95106aef3114848f952d54abd93eb68f341de3d7272df50ee7"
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
