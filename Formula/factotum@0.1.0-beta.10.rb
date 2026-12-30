class FactotumAT010Beta10 < Formula
  desc "Launch a lead agent that coordinates sub-agent groups for each client"
  # The factotum release workflow rewrites url, homepage and sha256. Edit other lines by hand.
  homepage "https://github.com/antch57/factotum"
  license "MIT"
  url "https://github.com/antch57/factotum/releases/download/v0.1.0-beta.10/factotum-0.1.0-beta.10.tar.gz"
  sha256 "a73685cbe8f4828c6d2c37bf64588471f3e4d0635ff24252db569df306ca209e"

  keg_only :versioned_formula

  depends_on "gh"
  depends_on "git"
  depends_on :macos
  depends_on "python"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/factotum"
    bin.install_symlink libexec/"bin/factotum" => "fct"
  end

  def caveats
    <<~EOS
      Factotum needs Claude Code 2.1.295 or newer.
      Run `factotum setup` once to check the plugins factotum relies on.
    EOS
  end

  test do
    assert_match "Factotum", shell_output("#{bin}/factotum --version")
    assert_equal shell_output("#{bin}/factotum --version"), shell_output("#{bin}/fct --version")
  end
end
