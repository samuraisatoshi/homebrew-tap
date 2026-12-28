class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.9.1"
  license "AGPL-3.0-only"

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.1/tipiti-v1.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "edbabc7cf999a19878399532ed3786b46ee82c5cd6bbd0305413a887ebd21a32"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.9.1.tar.gz"
      sha256 "c0cb165eed55d02e1db523b509332d6dc3d066275a199863af3a6e533afa1f07"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.1/tipiti-v1.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ab5257747e37c880f2134daa8e65f167baa6a2112c847711980a29c6648e276"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.1/tipiti-v1.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "236a859db714c8cf7b61e8094062a2a85ccf62ea2cc833fbed99e37767fd0d0f"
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
    assert_match "tipiti 1.9.1", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
