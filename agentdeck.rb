class Agentdeck < Formula
  desc "macOS workspace for coordinating AI harnesses"
  homepage "https://github.com/antch57/agentdeck"
  url "https://github.com/antch57/agentdeck/releases/download/v0.2.1/agentdeck-0.2.1.tar.gz"
  sha256 "c4644fb2a5ed7e85131fd19674c423585c86c238b0d3ceb1c1791cd0146a02ef"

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
