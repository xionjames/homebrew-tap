class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.8.1"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.1/xherd-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "2b7a19673c4c5d3f0645cdc186780a8a2723ee795b18df908498245cd7c7484a"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.1/xherd-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "a3004b18500168a1f365ef81ce7bb1bcfd77ed5d9043e3ce56eef0b0e639346f"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
