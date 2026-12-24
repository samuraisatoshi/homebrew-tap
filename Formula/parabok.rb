class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.1.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.1.0/parabok-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "114075f351ae6e397a853b3e698609363103b74cef2d2c1c8fe4a02a1e8410d5"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.1.0/parabok-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "281ee38432e772ff4f7f86ba0d94cbe0dcfb18cda31c49e33e222be2fadcdbd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.1.0/parabok-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "887c04d679fa76c98c4fbcde689a153fbf644cc809d979eb68c0ddf56dc3608a"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.1.0/parabok-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc331a41385a2f606549fcb7347b888fda239b2284bdb7049dda628d6d6e56fb"
    end
  end

  def install
    bin.install "parabok"
    prefix.install "LICENSE"
  end

  test do
    output = shell_output("#{bin}/parabok --version")
    assert_match version.to_s, output
  end
end
