class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.6.0"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.6.0/xherd-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "28a75b76868031b56197cd5d1fc2b4a1dccfb883c774c4f390652b2c24cbd351"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.6.0/xherd-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "e4490026fd1629917ba340d0376a74293fe6c483ea8fc1993bd8ec6e7ab55f89"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
