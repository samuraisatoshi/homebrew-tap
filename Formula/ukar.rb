# Homebrew formula template for Ukar (rendered by packaging/render.sh).
# Placeholders (@...@) are filled from SHA256SUMS and GitHub Releases base URL.
class Ukar < Formula
  desc "Governed AI engineering control plane (ukar-core, ukar-migrate, ukar-install)"
  homepage "https://github.com/samuraisatoshi/ukar"
  version "1.14.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.1/ukar-v1.14.1-mac-apple-silicon.tar.gz"
      sha256 "11d06322160f5296913b81e0dd4943354980f5b17d11e791593f5aee83ff747a"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.1/ukar-v1.14.1-mac-intel.tar.gz"
      sha256 "bd50c636552a1c6fbbe16442110ed8c6f4af7dff65395e6b0eef24567598a567"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.1/ukar-v1.14.1-linux-arm64.tar.gz"
      sha256 "6215edfae45e4435192142ecfab0de2e5f36f85e58dd824d710a8ed12a6c7fea"
    else
      url "https://github.com/samuraisatoshi/ukar/releases/download/v1.14.1/ukar-v1.14.1-linux-x86_64.tar.gz"
      sha256 "b9ccce3ff080905f52aac8af397109bfcc14d2f525f941fd7f845084397247dd"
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
