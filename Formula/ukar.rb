# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.11.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.0/ukar-v1.11.0-mac-apple-silicon.tar.gz"
      sha256 "56ed515eb731376597d8e693d99509b801ecd4828c42ded26a704e3e293f716e"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.0/ukar-v1.11.0-mac-intel.tar.gz"
      sha256 "c45fa17dbf323b762ddca8f7fd5301a8583220a09bf16de76cc3ecfed80bc1bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.0/ukar-v1.11.0-linux-arm64.tar.gz"
      sha256 "54b1d9ce45212739cafecb06006d16bb144756ed516bdf8a063f0e7300d993b6"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.0/ukar-v1.11.0-linux-x86_64.tar.gz"
      sha256 "5477acc5c23d4a1da5064b23559d19938bf886a79b32723656ed7222b35609d8"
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
