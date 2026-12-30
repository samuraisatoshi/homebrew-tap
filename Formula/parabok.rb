class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.0/parabok-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "0c07d59eb1cb8f18f6cec69be355b7b1aeea0840a82c1c1562e6c2b533b939e8"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.0/parabok-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b34069495832544c6ddf48e7f96d1a9da19295f0394177e2edb43f651a0622b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.0/parabok-v1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0496f5d12fbfb83320219efcc3b6591a93b19a3e88c624be9921d1ef2f85df62"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.0/parabok-v1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9814fa71712b1d40eb05d61c77c8df0559a198792304a15f923e0f668818546"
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
