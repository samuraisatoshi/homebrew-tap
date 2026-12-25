# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.16.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.0/ukar-v1.16.0-mac-apple-silicon.tar.gz"
      sha256 "2cccbd2872bbac025aa4a60cc5b4d814000bec5186e49a522e2a08f3398c6ffc"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.0/ukar-v1.16.0-mac-intel.tar.gz"
      sha256 "d825b8280c91e3ffb7d057b83c2b7c0a7c749c270941800a8fa40c26cd3fffe7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.0/ukar-v1.16.0-linux-arm64.tar.gz"
      sha256 "fa1f27b5d3593a799070be8884796db9cef004ddfba10030cacba65f3f8c8365"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.16.0/ukar-v1.16.0-linux-x86_64.tar.gz"
      sha256 "18996217a468a560c9ca905d8628c7a1d53708b2c60d937a402a9439e40bac70"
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
