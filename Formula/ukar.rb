# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.10.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.1/ukar-v1.10.1-mac-apple-silicon.tar.gz"
      sha256 "af7e1469055135308b8c4462fecb975a885c77d6150639a562b72b89db03be3a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.1/ukar-v1.10.1-mac-intel.tar.gz"
      sha256 "152690b2a08d381f5c3a62d530cb1cad86280520fbb4af660dfef07c57d7bed5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.1/ukar-v1.10.1-linux-arm64.tar.gz"
      sha256 "cadbcc6a1a5ed9882329951d8b18288686e4d7f73b92fc4818eb1af792c59fdd"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.10.1/ukar-v1.10.1-linux-x86_64.tar.gz"
      sha256 "bf4d58c87132bc79c644a2aac7f76fb088d30bf9513dd1466f7d9a56f8317316"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install"
    prefix.install "LICENSE", "NOTICE" if File.exist?("LICENSE") && File.exist?("NOTICE")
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
