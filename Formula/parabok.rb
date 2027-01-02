class Parabok < Formula
  desc "Records hypotheses, trials and the frontier of an agent's work outside Git"
  homepage "https://github.com/samuraisatoshi/parabok"
  version "1.2.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.2/parabok-v1.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "ad1e6f681225ad396bbe65c699d1723ad4b506de474cd9deffcb97b07b535b92"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.2/parabok-v1.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "3cb51b25e581d648d7ce67555633c804d8304fbb20200ce7b9125f57f824fb1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.2/parabok-v1.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbb5d068b89284801b064afb4585534d905a4ed2723abf548b629d353f3ccebf"
    else
      url "https://github.com/samuraisatoshi/parabok/releases/download/v1.2.2/parabok-v1.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dac3b665bf1ee061b4b2d5f6fa9e538a85f46c5e8c92af49abe8914c429e235f"
    end
  end

  def install
    bin.install "parabok"
    prefix.install "LICENSE"
    prefix.install "NOTICE" if File.exist?("NOTICE")
    prefix.install "THIRD-PARTY-NOTICES" if File.exist?("THIRD-PARTY-NOTICES")
  end

  test do
    output = shell_output("#{bin}/parabok --version")
    assert_match version.to_s, output
  end
end
