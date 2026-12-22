class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.8.4"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.4/xherd-0.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "344f541cbc4cb205269706cdb0adfe8c8dd9e8f01c41f525fb2dbe8c6d24f482"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.4/xherd-0.8.4-x86_64-apple-darwin.tar.gz"
      sha256 "fb50116da1e5ba7b3870eae947ca6e234cf45598de762face1cc148ea51fe58d"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
