class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.8.0"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.0/xherd-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "0ad7a5645e579968aed5f460418ce7ca268a43995e8c5ae6138009420d8be9cb"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.0/xherd-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "18ab61f3b53ba0287c754e0cc5c3407326d3aa49eeb7ee0439f717b69f115ecc"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
