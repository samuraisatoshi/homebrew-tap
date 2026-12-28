class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.8.2"
  license "AGPL-3.0-only"

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.2/tipiti-v1.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "6df2c0b79cd949fe1c15eb9914c53315cc2f591fcb8acd7c04d9deab92a146c7"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.8.2.tar.gz"
      sha256 "ec5b67a61c81f3772789497ccbf84a993f6eab7302e57020c26f01ccad99642c"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.2/tipiti-v1.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d0b648ba8131cd9f77ee6415047ab9160b97fb6bc1b2fea3d87984d90de18c4"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.2/tipiti-v1.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82a799e8bd73cf9fe511f5ccabdf8b160de6118c76ceb5b7b3faa7e7652cc31f"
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
    assert_match "tipiti 1.8.2", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
