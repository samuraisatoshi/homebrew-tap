class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.4.0/tlc-rs-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "93dcc59b73efe6a6e0e6388f62457a9301d29c36ed5e2c1e14cc106864e65850"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.4.0/tlc-rs-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "4484484979be555ee34a4a31153ced0c05a9ba9f7649c971ab9ac9e88804b50e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.4.0/tlc-rs-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4909c57ecf6ca14641cf8a1bfb750d3a6589ee3e0b6672359db0beed532053b0"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.4.0/tlc-rs-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a10523a5f9524e7867e09a24e23e87c5bd4cb1c738b398c8adc03613dabb849"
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
