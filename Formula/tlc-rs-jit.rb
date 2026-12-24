class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-jit-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "c1834f303b3f09af6e2240bd61c221f9776eda4977703d431c2ef00008b963df"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-jit-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd447f555c0b7755abf13087c3a94cfd3cd7ea74af1abb9f1a296d2c61263fdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-jit-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbc16a70abadb5bfb4ff5fa5bb19483eee3d46d16fdaa0f4b93457979314ea2c"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-jit-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3df2c3d5c7e8161d0dc02ea951e5f50e22c45e2e2d3848f7a497f430d80848bc"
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
