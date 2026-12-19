class Xherd < Formula
  desc "Run, watch and steer many coding agents, each in its own git worktree"
  homepage "https://github.com/xionjames/xherd"
  version "0.8.2"
  license "GPL-3.0-or-later"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.2/xherd-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "08683de2b9e6d5166ad96ab21ba89727341541041163a0bd3f04e3d06cbb1da7"
    end
    on_intel do
      url "https://github.com/xionjames/xherd/releases/download/v0.8.2/xherd-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "4a0225c8e3dd6f8ba4ea4583898881a5b6e26230eef1cc8e324ab55efdefd540"
    end
  end

  def install
    bin.install "xherd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xherd --version")
  end
end
