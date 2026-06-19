class GremlinSnot < Formula
  desc "A terminal chaos gremlin that does weird shit to your terminal"
  homepage "https://github.com/antch57/gremlin-snot"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/antch57/gremlin-snot/releases/download/v0.1.0/gremlin-snot_0.1.0_darwin_amd64.tar.gz"
      sha256 "3f6be9d896c7387f111884a6b26e3a7f0eceeeecae55860f6eb0c4d4416ffd86"
    else
      url "https://github.com/antch57/gremlin-snot/releases/download/v0.1.0/gremlin-snot_0.1.0_darwin_arm64.tar.gz"
      sha256 "7c20b0c57759719efd247104fafa5e3cbd8692f87d520c3ae18ca2650bb9ccbb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/antch57/gremlin-snot/releases/download/v0.1.0/gremlin-snot_0.1.0_linux_amd64.tar.gz"
      sha256 "7ef3d43a64ac6d64d4a60b3a00ed19d4dae2ac072e35423cee71a2a019470f25"
    else
      url "https://github.com/antch57/gremlin-snot/releases/download/v0.1.0/gremlin-snot_0.1.0_linux_arm64.tar.gz"
      sha256 "09eb9e7fd1925a2a6c17ae5d5008118a42b1720ac19a30e5d4d24e9c8741bf99"
    end
  end

  def install
    bin.install "gremlin-snot"
  end

  test do
    assert_match "gremlin-snot", shell_output("#{bin}/gremlin-snot --help")
  end
end
