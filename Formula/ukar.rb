# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.18.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.18.0/ukar-v1.18.0-mac-apple-silicon.tar.gz"
      sha256 "e683e5a2b4dfe8543104ddf45856ec1a1f5a0512a3f17690211c5f51fa14d608"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.18.0/ukar-v1.18.0-mac-intel.tar.gz"
      sha256 "ea578bc01585c6b3f0da83a05cc3dfadff6961f2215eceb5a19ef5ae738821f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.18.0/ukar-v1.18.0-linux-arm64.tar.gz"
      sha256 "fb074ae36d148d978cff52f858b6114e85003b212dede04a46cb66d14184f686"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.18.0/ukar-v1.18.0-linux-x86_64.tar.gz"
      sha256 "7e39030b5d894fafa876447d848a9307d22fad2d5e7ad8398de99455fb10ac22"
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
