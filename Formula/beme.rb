class Beme < Formula
  desc "Local-first personal execution-context runtime for AI agents"
  homepage "https://github.com/0merUfuk/beme"
  version "0.1.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.1/beme-darwin-arm64.tar.gz"
      sha256 "5ae0c92bba1b27b0229bc764e583e7d8327aae26a2fb0ca4a089c029cf0c9a32"
    end
    on_intel do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.1/beme-darwin-amd64.tar.gz"
      sha256 "ab65ee7488277631c69ec1f5989a96133d74d2aae97514fa318aa61d4c5c2e62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.1/beme-linux-arm64.tar.gz"
      sha256 "578b382cfa54b3ba8790d3c7ddb2238a9546fc10348b46ca2c15234be996feec"
    end
    on_intel do
      url "https://github.com/0merUfuk/beme/releases/download/v0.1.0-alpha.1/beme-linux-amd64.tar.gz"
      sha256 "2c4faf4ae795300f78eaa8a5a99c110c3b6d708454f58c239c86bdbef11c6069"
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
    assert_match "beme", shell_output("#{bin}/beme --version 2>&1", 2)
  end
end
