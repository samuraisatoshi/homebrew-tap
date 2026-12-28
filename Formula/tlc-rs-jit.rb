class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-jit-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "a8d7d67c41c70a34d4004aa0e9e1ad3db550285ccec34e9f700485a4e4f516b6"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-jit-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "915173d91b0a7528032eea1bae4f693f744afe4df721a5e9c4b035af6855dfd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-jit-v0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96e9a4ac7b3b4173c963ba20ee3326cc24eb8ff36cea6fe416eedb1cb46302e8"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-jit-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c72fffc84c2dcd1f74ac3b376b5f68f4eae509ae7f493c2ca1c1af7c8012bf5"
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
