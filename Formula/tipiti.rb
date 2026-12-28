class Tipiti < Formula
  desc "Domain-aware archival container over zstd with read-only NFSv3 mount and PQC"
  homepage "https://github.com/samuraisatoshi/tipiti"
  version "1.9.0"
  license "AGPL-3.0-only"

  depends_on "zstd"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.0/tipiti-v1.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "68ba2d196fe090818550b95ccb2b5377074f3ffd9e8d459144b7ec3b47ff269c"
    else
      url "https://github.com/samuraisatoshi/tipiti/archive/refs/tags/v1.9.0.tar.gz"
      sha256 "7cb73a2ca79d2851ef55e1dfc5a259abf507432b27504752fadc66414d05529e"
      depends_on "rust" => :build
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.0/tipiti-v1.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "641c46effc82e5559643896b383e00516791e90f7649d655279557072666c87c"
    else
      url "https://github.com/samuraisatoshi/tipiti/releases/download/v1.9.0/tipiti-v1.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ba0499f858daf5fc500585be1a1c7a4ef9565a1eb243528ad5c8f2fa7df2b12"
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
    assert_match "tipiti 1.9.0", shell_output("#{bin}/tipiti --version")
    assert_match "manifest_sha256:", shell_output("#{bin}/tipiti help --manifest")
  end
end
