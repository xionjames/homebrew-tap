class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.8.3"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.3/xherd-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "f62ce505d456bfabf552d2e5e5329e56676944a03dcf5c2a6bcfefdb8da43543"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.3/xherd-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "b6fd7ff9fb0986f811f642e0c9ea5629f4f47124221529525e70ea864ba217e7"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
