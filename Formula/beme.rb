class Beme < Formula
  desc "Local-first personal execution-context runtime for AI agents"
  homepage "https://github.com/0merUfuk/beme"
  version "0.1.0-alpha.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.4/beme_0.1.0-alpha.4_darwin_arm64.tar.gz"
      sha256 "c9fa3c6baaceff6baf0851fd058f41904a86c8b2b5880caa0130b163f1b4dd92"
    end
    on_intel do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.4/beme_0.1.0-alpha.4_darwin_amd64.tar.gz"
      sha256 "5ba113c3d2dcb4652bf6c24c78bdbcdc39ea66ba24791568985e3e0b82e2a350"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.4/beme_0.1.0-alpha.4_linux_arm64.tar.gz"
      sha256 "3e6767976efb064dc13fe7feb7d996c7a8195f23da30e20a1fe90999ab846a84"
    end
    on_intel do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.4/beme_0.1.0-alpha.4_linux_amd64.tar.gz"
      sha256 "13dc7058e0be039f281b31d69722aefea9e8e4090c3c94c2f18d285f6843703a"
    end
  end

  head do
    url "https://github.com/0merUfuk/beme.git", branch: "main"
    depends_on "go" => :build
  end

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/beme"
    else
      bin.install "beme"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beme --version")
  end
end
