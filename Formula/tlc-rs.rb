class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d69e937eab691355641f3ee7645ffb465c356d127ebaef26ec38f42235c2ba26"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c895f74e2b6748c7429eab7602dcae7d1e4f5434488d57e5c1fe47d4ff7d43e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7cd4ac94266898e4088308269c9f8c8914db9e546826efd4b39ed861e25420e1"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d793b476bc9e5c1a854ee5056c5d41182cd42172db798d08b1bc2f7dfd9734e5"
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
