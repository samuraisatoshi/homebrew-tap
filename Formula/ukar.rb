# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.13.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.13.0/ukar-v1.13.0-mac-apple-silicon.tar.gz"
      sha256 "96fa4cbe696d214b0ad393695abe2c07139a2ddf31c7b041a39075b46b2b0890"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.13.0/ukar-v1.13.0-mac-intel.tar.gz"
      sha256 "32685419336033ff38c7a3d2fdc849c6e00143f4efecf5ca582e0ab9402eb026"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.13.0/ukar-v1.13.0-linux-arm64.tar.gz"
      sha256 "1f370b01c9b70ed67c9dce19e11cbf426a88ee518b2caf0afa70900f7f14cac7"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.13.0/ukar-v1.13.0-linux-x86_64.tar.gz"
      sha256 "6a22f254882ace8a0cb9d052dcb36323cae3131607a811c71910a42b5093fac3"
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
