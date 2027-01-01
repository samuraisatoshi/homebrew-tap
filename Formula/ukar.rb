# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.23.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.23.1/ukar-v1.23.1-mac-apple-silicon.tar.gz"
      sha256 "f433b517a4b22926ce1b0d9fd294cb36af1887ecf667ad1a273ea11c64cfdc0b"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.23.1/ukar-v1.23.1-mac-intel.tar.gz"
      sha256 "f265a68dad01f7f2d745e02917c11a065ff40a46426cf09677ec070c2587213a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.23.1/ukar-v1.23.1-linux-arm64.tar.gz"
      sha256 "4108e9b474fa80bc4b9127083d66be5d11b7639a757870ae0990ba92dd22080f"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.23.1/ukar-v1.23.1-linux-x86_64.tar.gz"
      sha256 "2e92c21b1166e13388f3f4574fe2aa8caaf4346cc0db45b17aa3b91e20e24200"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install", "bin/ukar-cli"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE") && File.exist?("NOTICE")
    prefix.install "COMMERCIAL-LICENSE.md" if File.exist?("COMMERCIAL-LICENSE.md")
    pkgshare.install "harness" if Dir.exist?("harness")
  end

  def caveats
    <<~EOS
      Run the installer to configure PostgreSQL, Ollama, and MCP clients:
        ukar-install

      Check the installed core version:
        ukar-core --version

      Compiled harness reference trees are installed under:
        #{pkgshare}/harness
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ukar-core --version")
  end
end
