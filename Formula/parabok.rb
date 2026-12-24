class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.0.1"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.1/parabok-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "c8fca15aaae4dadd99fc4de44df0a674e4eb70db91e953d67c92720dcacb6ec5"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.1/parabok-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "f8fa3386d88d57ecb0def1e214cea86a268a58d66a0e1062c737de402f5cb674"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.1/parabok-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "081eedc0069f2f07bc926aed1e62cc58f3c55a95d586e15b3664adb2a29772f9"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.0.1/parabok-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7436dd3a813599072e340fcd5664c116e1a923d6da5fa6bc32c110e116b95d37"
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
