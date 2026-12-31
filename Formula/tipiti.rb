class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.11.0"
  license "AGPL-3.0-only"

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.11.0/tipiti-v1.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "53aaefa9088512b2d59b3b37cc35694960e4df59b04028110294ebed446af89e"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.11.0.tar.gz"
      sha256 "d027dcde264f7df3125613c73db18fc6ae7fe261496ae17bbb0f463576259638"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.11.0/tipiti-v1.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb736f132b23cb03da41c4450feedb7c277a7feebf032f30fe5740e3880d14b2"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.11.0/tipiti-v1.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7df2cccc726fa68d291711868d7a59d503ab0763d79204831670af831f1d71d1"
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
    assert_match "tipiti 1.11.0", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
