class TlcRsJit < Formula
  desc "Transitional alias for unified tlc-rs (Cranelift JIT and Metal are built in)"
  homepage "https://github.com/samuraisatoshi/tlc-rs"
  url "https://github.com/samuraisatoshi/tlc-rs/releases/download/v0.9.0/tlc-rs-addons-v0.9.0.tar.gz"
  version "0.9.0"
  sha256 "e013d3a286fd160985bb535386473d315dd1d533980840f0a2dafe1be33e5018"
  license "MIT"

  deprecate! date: "2026-12-28", because: "is now unified into the tlc-rs formula"

  depends_on "samuraisatoshi/tap/tlc-rs"

  def install
    bin.install_symlink Formula["tlc-rs"].opt_bin/"tlc-rs" => "tlc-rs-jit"
  end

  test do
    output = shell_output("#{bin}/tlc-rs-jit --help-llm general")
    assert_match "tlc-rs", output
  end
end
