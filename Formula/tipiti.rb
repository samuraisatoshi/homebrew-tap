class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.8.1"
  license "AGPL-3.0-only"

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.1/tipiti-v1.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "591c4bfa013378f2de22fa42193426f477a58d046542d836b1af197deea5956b"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.8.1.tar.gz"
      sha256 "0fdfde45402b1457d7592b2235254664e5617635c0bdaca891dd90542486fdb6"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.1/tipiti-v1.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8dc3d8daa386aa88cbff704635cc86fa830c5619d210920b91c7a8853185981"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.8.1/tipiti-v1.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "919b766114580a495c08e2cbd8955342741fcf2b08c16e3336562bab232927ca"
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
    assert_match "tipiti 1.8.1", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
