class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "9046d7885aac413e3d2e6fe902993e37079de1c3387ce54ca2d8b190d674cd3c"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d477d5ececb99917b7b391c902f6385cbb06002478251e3a79b720dc34ea706"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60a64cf31c1bbcddae68cc995e0f688a4102040e85a8837e67e962f4e285737f"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.3.0/tlc-rs-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b8bdd27d6d8b9496812848b77983c1b318661ba2ee37be6d8d7d439d0e0ead8"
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
