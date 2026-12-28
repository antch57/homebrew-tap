class Agentdeck < Formula
  desc "macOS workspace for coordinating AI harnesses"
  homepage "https://github.com/antch57/agentdeck"
  url "https://github.com/antch57/agentdeck/releases/download/v0.8.2/agentdeck-0.8.2.tar.gz"
  sha256 "adb7839064b5cf5e53a40f9f9e691eec7330a7fa6b1582a0a7981b6cfc70ed8b"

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
