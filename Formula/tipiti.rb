class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.8.0"
  license :cannot_represent

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.0/tipiti-v1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "07b9a4f86e1f3666d0a0bd6a41553f5d78368d7e1a150e12ef48cced8398baa9"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.8.0.tar.gz"
      sha256 "253990768562e279b2f64e32edc8f0d1b06ce0afa47049175617f99288c81ec9"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.0/tipiti-v1.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99e43e584a352ae260281871679c0cb41a169690659029fe9044fc842dbfd96c"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.8.0.tar.gz"
      sha256 "253990768562e279b2f64e32edc8f0d1b06ce0afa47049175617f99288c81ec9"
      depends_on "rust" => :build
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
