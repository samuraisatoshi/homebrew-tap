# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.21.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.21.0/ukar-v1.21.0-mac-apple-silicon.tar.gz"
      sha256 "7bc15a4a261ad6ae87b6be2381acd64a80f786c858d2aa2bf1f3925873e63e23"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.21.0/ukar-v1.21.0-mac-intel.tar.gz"
      sha256 "36bf8d855e766e6977acff718af37e17a557c45097e5af814d1cb8548c89cc5f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.21.0/ukar-v1.21.0-linux-arm64.tar.gz"
      sha256 "d5830f52673b8a207516ecd5dd23eaaca12784c251d242cf89f5c76e5e2f512c"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.21.0/ukar-v1.21.0-linux-x86_64.tar.gz"
      sha256 "2a735999a0daaea561633ac47674564660167ee5b0960da3c910d4f050c8f121"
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
