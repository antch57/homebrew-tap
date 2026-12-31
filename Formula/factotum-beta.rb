class FactotumBeta < Formula
  desc "Launch a lead agent that coordinates sub-agent groups for each client"
  # The factotum release workflow rewrites url, homepage and sha256. Edit other lines by hand.
  homepage "https://github.com/antch57/factotum"
  license "MIT"
  url "https://github.com/antch57/factotum/releases/download/v0.2.0-beta.12/factotum-0.2.0-beta.12.tar.gz"
  sha256 "87d1949d0d6599405033391656c29c21ea770d76d2de91626588abe1f330645c"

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
