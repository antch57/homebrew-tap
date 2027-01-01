class FactotumBeta < Formula
  desc "Launch a lead agent that coordinates sub-agent groups for each client"
  # The factotum release workflow rewrites url, homepage and sha256. Edit other lines by hand.
  homepage "https://github.com/antch57/factotum"
  license "MIT"
  url "https://github.com/antch57/factotum/releases/download/v0.2.0-beta.17/factotum-0.2.0-beta.17.tar.gz"
  sha256 "45b6076ba513537a1612cc03223e0521d2d7342fad3f5fb9f3bac33e68b097da"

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
      Run `factotum setup` once to check the plugins factotum relies on.
    EOS
  end

  test do
    assert_match "Factotum", shell_output("#{bin}/factotum --version")
    assert_equal shell_output("#{bin}/factotum --version"), shell_output("#{bin}/fct --version")
  end
end
