class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.0.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.0/parabok-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "8541d053af5db874b09bb1fc976918445db1d10ed67b518f6927b5455f6ab406"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.0/parabok-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "b367495712a893b6d2f8728a57695f68e2e63897303441f22af9b0bfaeff8e0f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.0/parabok-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27032d5fd5ff667f4d9d6424a77fb8957c6dad0680c9c0b5ef64d30d8b8703a7"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.0/parabok-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0d804466426923fae49aa7ce3dc398efe3b233f970e3783f9cc4f3e0e95d9bd"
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
