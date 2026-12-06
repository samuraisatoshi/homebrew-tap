class TlcRs < Formula
  desc "Native Rust port of the TLA+ TLC model checker and PlusCal translator (zero JVM)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "557ac582336d53bdec914be6b9c510955941579b179c9a5a60163c4d4ce0b748"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9323817ea787b95569b102a41151a2b2a144869050a2954b1d0a055c7ba48694"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d5e78313cec41b93de33ee7237ae6484f8bf7d120a3b8555a0acf60db68c047"
    else
      url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.5.0/tlc-rs-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cccfd02bdc6b9f2eb80c49beb56b8ae5c3d2bf6178e0e91b6c47c0f234cfa915"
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
