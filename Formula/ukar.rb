# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.12.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.12.0/ukar-v1.12.0-mac-apple-silicon.tar.gz"
      sha256 "3c844a9592d991bf9c9b6e596c4d0a44355454ca808485cb7d701619047de925"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.12.0/ukar-v1.12.0-mac-intel.tar.gz"
      sha256 "6f87f2b47e2d2542a71996f79433cb660b5f80b0c246bfd5d554b9495e479fac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.12.0/ukar-v1.12.0-linux-arm64.tar.gz"
      sha256 "476ef89bf6e60954e235ad60d744785ff3f111314f0679bd23dab180dc2fddfe"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.12.0/ukar-v1.12.0-linux-x86_64.tar.gz"
      sha256 "ba898423517560cd3a26ba9db807d5b51d5b10f2b0d8b531532184fa295a67d5"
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
