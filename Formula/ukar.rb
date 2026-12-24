# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.11.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.2/ukar-v1.11.2-mac-apple-silicon.tar.gz"
      sha256 "5d1072278654973318d5788f0f8a6282567663e15de7f0dfe846407a2f8b00be"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.2/ukar-v1.11.2-mac-intel.tar.gz"
      sha256 "cf677047b86da9cdb9224e9081cd62480cc5dd258fe66a42715d3d6720b0b164"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.2/ukar-v1.11.2-linux-arm64.tar.gz"
      sha256 "a0f00cf3aaffb2c7dd95ecc07a4b7cb073e1a5c8fd73f14cbc62b1a6ed92a089"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.11.2/ukar-v1.11.2-linux-x86_64.tar.gz"
      sha256 "5b46f79a7d0c4fab7f79a5b24915918d05193e7121f3eb940247db4315ff344f"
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
