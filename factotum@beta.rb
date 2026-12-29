class FactotumATBeta < Formula
  desc "Launch a lead agent that coordinates sub-agent groups for each client"
  # The homepage and url are placeholders that scripts/update_homebrew_formula.py rewrites on every beta release.
  homepage "https://github.com/antch57/factotum"
  license "MIT"
  url "https://github.com/antch57/factotum/releases/download/v0.1.0-beta.1/factotum-0.1.0-beta.1.tar.gz"
  sha256 "3521593867b2f6f34653f738036f0432c33ad03707e5dcfcee03420ebb1d8b42"

  conflicts_with "factotum", because: "both install the factotum and fct commands"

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
    EOS
  end

  test do
    assert_match "Factotum", shell_output("#{bin}/factotum --version")
    assert_equal shell_output("#{bin}/factotum --version"), shell_output("#{bin}/fct --version")
  end
end
