class Agentdeck < Formula
  desc "macOS workspace for coordinating AI harnesses"
  homepage "https://github.com/antch57/agentdeck"
  url "https://github.com/antch57/agentdeck/releases/download/v0.1.0/agentdeck-0.1.0.tar.gz"
  sha256 "b67de9a4e2c29f94f067aa9d1ec59ed85f594e3969cfdfd5d92f1d70258bea9c"

  depends_on "gh"
  depends_on "git"
  depends_on :macos
  depends_on "python"
  depends_on "tmux"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/agentdeck"
  end

  test do
    assert_match "Clients", shell_output("#{bin}/agentdeck")
  end
end
