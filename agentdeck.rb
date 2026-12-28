class Agentdeck < Formula
  desc "macOS workspace for coordinating AI harnesses"
  homepage "https://github.com/antch57/agentdeck"
  url "https://github.com/antch57/agentdeck/releases/download/v0.8.0/agentdeck-0.8.0.tar.gz"
  sha256 "a2da216500325ccb4fc21847b50e1eeeda21c390ce7e0c0c5fc314e0626be2e1"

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
