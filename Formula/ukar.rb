# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.11.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-mac-apple-silicon.tar.gz"
      sha256 "77c9d7551f461605e6c038be2bf11704af30cb4ec499806f5b5aced6c324a8ff"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-mac-intel.tar.gz"
      sha256 "08610790354a1a46434bf928543fe1d346508dede89fc6e25e1dc5d8cfebbb45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-linux-arm64.tar.gz"
      sha256 "3c996abb17b1a2d405fd1f6ad8ee9f7fd73d1aa5070a840508726a19c99d0a74"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.3/ukar-v1.11.3-linux-x86_64.tar.gz"
      sha256 "fb60b8920dc8a1b7f06422d273bb0e4a7c4b3417de461dc43b7fc900c130cb8e"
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
