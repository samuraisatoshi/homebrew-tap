class TlcRsJit < Formula
  desc "Optional tlc-rs binary with Cranelift CPU JIT and opt-in Apple Silicon Metal"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-jit-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "b882f348364a0998e2bd1692a1376f1140916c24a8474a0b4789a6a3c98dac26"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-jit-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "562fb759c100b5344bb7fa96571e8fbbd78f5e21a176050f7ed84e16dd9ed2ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-jit-v0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c0e103b3f2b17dd96c1a3e86699a340d5e674fb48608cef8fe92be324132d9c"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.2/tlc-rs-jit-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ad85ad0849562d1872686110b77d74ecf11cf990cd693bffb43b23d1eb67626"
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
