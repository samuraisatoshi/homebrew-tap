class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-jit-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "8bbb9d474c9e7b5abf23ecd7f2ca1ef0e057f39b9d2d966980e706e81e59f89b"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-jit-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "12ef80ba81a28b570d76d2a768e2ed1857e6b3586387367518bd345c40539f6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-jit-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2c157510dbe9c9c4073e6e3aa579c7c36011673daa3c452eb5c2345c37e0988"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.7.0/tlc-rs-jit-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85a21947398ec1f121f2d83b4b63ee79315ad7056c07088249d6f7338098faa6"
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
