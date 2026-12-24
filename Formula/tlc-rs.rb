class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3c94de6e52fc29ba2cf54bbf4ecf17ae19060ecc5a0f90bbdf07d38449bd922f"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "8dab32a13e52dfaabf958937469e295b86c19b1ab64852fdb435b07dc9e85765"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1393a47def0980c52d7bbe4af768b4a2973783e8c5765bba00ef8b59945006bf"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.6.0/tlc-rs-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d34b24a77bb93ac17dcb571509624047378ae1d0cbede65c263052812f8df936"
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
