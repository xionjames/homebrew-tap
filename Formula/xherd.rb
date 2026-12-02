class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.7.0"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.7.0/xherd-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "01b47c9c46158fefd89d9feb6cdc8a34efc95b74e617dd5d7f1d3d9336fb8cc6"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.7.0/xherd-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa1bab390d18ab68b8853bb8ee3282b1330e4da38eaefbdf3692a9ba55158be7"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
