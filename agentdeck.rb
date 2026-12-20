class Agentdeck < Formula
  desc "macOS workspace for coordinating AI harnesses"
  homepage "https://github.com/antch57/agentdeck"
  url "https://github.com/antch57/agentdeck/releases/download/v0.4.1/agentdeck-0.4.1.tar.gz"
  sha256 "47964a413c2f68fbf1e00da820b5ca34f508c95e123c153bfc87b90f53106616"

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
