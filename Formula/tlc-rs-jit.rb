class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-jit-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "928bb84b4fac74014de311a549acd31ea8c6f3e2331f1447a68b0fa3576ae3cc"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-jit-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "16f1401ababb50dbdfc44536d7c9e01a260b98068a46d07badc892d7724029ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-jit-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a13f609db036e5165f828459484d2fac3d6bb4107e9bd4d6b5810e409466516"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.1/tlc-rs-jit-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6dd8994313bc9af1d4788a992c7ccc63b0561a416305847323fd18bdd2e04c5"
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
