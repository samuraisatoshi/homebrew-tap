class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.0/tlc-rs-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce7c956d00e34850195b79e8f62e5e025ac4a0786fd245115cc5b109cb8d1abe"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.0/tlc-rs-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "c8473dccab6185119ffb231b91b81fc10c8398b5ede4720df8356898c66fb659"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.0/tlc-rs-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d199228eaca747e72f3b94a27ca90a10053ef6670be09325c702d97bf9de1317"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.2.0/tlc-rs-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a63f4c0e0278f83ff18ca861b4387b1e5a19ff6a1d7402a48d8d233aff77cab"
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
