# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.15.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.1/ukar-v1.15.1-mac-apple-silicon.tar.gz"
      sha256 "afeba2325f226553567f3cbe0eafa1d0bdf02babdcd7e560f4504796aa1572b9"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.1/ukar-v1.15.1-mac-intel.tar.gz"
      sha256 "4c96634697f144740afda83b0a9d75586296e3b90a45a428a3cb24bbdfcf5ebb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.1/ukar-v1.15.1-linux-arm64.tar.gz"
      sha256 "edceda1b4433d29ca5464dacb7a91ad4413b99c59f31e0f5e15c2e3be832a718"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.15.1/ukar-v1.15.1-linux-x86_64.tar.gz"
      sha256 "475ffe9727cc70a08a5ea040e99b10cbe5c2ea9eb4b5cebd21d586c6608f10ee"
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
