class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.8.0"
  license :cannot_represent

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.0/tipiti-v1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a191a37ab5144145353bf2045edcec658be3d1b5b51244d6772c81459b7c7aea"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.8.0.tar.gz"
      sha256 "253990768562e279b2f64e32edc8f0d1b06ce0afa47049175617f99288c81ec9"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.0/tipiti-v1.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e5f49c0f21a08c134fab525834c22cad51f3346855f40b242741cf34685934b"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.0/tipiti-v1.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b01c277d26e28d4a6bf04d47df9c97c07d8d7564401fe1969acc01836dd05ac"
    end
  end

  def install
    if File.exist?("tipiti")
      bin.install "tipiti"
    else
      system "cargo", "install", *std_cargo_args(path: "crates/tipiti-cli")
    end
    prefix.install "LICENSE" if File.exist?("LICENSE")
  end

  test do
    assert_match "tipiti 1.8.0", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
