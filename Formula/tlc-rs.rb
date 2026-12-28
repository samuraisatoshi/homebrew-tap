class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "a442693d6e5b4af324036d89617a9138b55d1fdc640c4ee7a7985ae34c2e4226"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "37a57761edcc40d118d6370a619bdf58159bde1599e20c3d3c33af3150b8038f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-v0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d4a74670ca175f3d50519f7230863c5215a4ffea18ad5617aff08b24b189f78"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.8.3/tlc-rs-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb822f585104bf720e557d7e32750251b3e5280d5f379f52d1b8d9e6bd933a59"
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
