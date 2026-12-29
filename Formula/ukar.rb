# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.20.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.20.0/ukar-v1.20.0-mac-apple-silicon.tar.gz"
      sha256 "3075297e21766671c3d3ee06092ed9a488fd7dff3334c64987f345a1c9904786"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.20.0/ukar-v1.20.0-mac-intel.tar.gz"
      sha256 "92c1a1e081a2cf58568e234ba948662201d9639dbc8c87d54481998675642e30"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.20.0/ukar-v1.20.0-linux-arm64.tar.gz"
      sha256 "3a2c0b271ffb31b95990e04994dcc6081b5f79ec6b8cabef5f5778a746388144"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.20.0/ukar-v1.20.0-linux-x86_64.tar.gz"
      sha256 "0ceb6e5e71f63302d433fca4441fb1b0c6ebd975a85bbae34a3d26cb9a1110b5"
    end
  end

  def install
    bin.install "bin/ukar-core", "bin/ukar-migrate", "bin/ukar-install"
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
