class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "d70e4e95d80b570bbbf2f35425a6f0480d643f7d920b10a78390604e14d90746"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b0a336b8cdfa87f6d12fd97d0fd4157e843674542fff19b03567ed345ed4e441"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ae461197e261addff599a019d96674e6bbd1b6339390cc237b3023417db480b"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da8f93a591a262945dfbeb9a6a66c17ba0cb47eab67b60f43970d64403d5c55c"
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
