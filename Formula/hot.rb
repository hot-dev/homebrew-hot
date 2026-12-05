class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.21/hot_3.0.21_macos_arm64.tar.gz"
      sha256 "4cbe6a5c5099de0a0848d340d44bf9620fae375c9b6491805a511501ce5f3d45"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.21/hot_3.0.21_macos_x86_64.tar.gz"
      sha256 "6c9b0de2f8b552426723a10507af38296b78b0f76d08665118bd3ebcf7357ecb"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.21/hot_3.0.21_linux_arm64.tar.gz"
      sha256 "b4c4ddffb777d7111c65c55f0941979198d70c3f001543d9fd7ad0a80ffd360f"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.21/hot_3.0.21_linux_x86_64.tar.gz"
      sha256 "c134dfb02e1e18254bcb6ce80b38c687522d6191a637a4204ece8d46f185e7e9"
    end
  end

  def install
    bin.install "hot"

    # Install hotbox Linux binaries (for container tasks via hot dev)
    (share/"hot/bin").install Dir["bin/hotbox-*"]

    # Install standard library
    (share/"hot/pkg").install "pkg/hot-std"

    # Install database migrations
    (share/"hot/db").install Dir["db/*"]

    # Install app assets (CSS, JS, images for dev server)
    (share/"hot/app").install Dir["app/*"]

    # Install AI resources (AGENTS.md and skills)
    (share/"hot/ai").install Dir["ai/*"]

    # Install init templates
    (share/"hot/init").install Dir["init/*"]

    # Install license and notice files
    (share/"hot").install "LICENSE"
    (share/"hot").install "NOTICE"

    # Generate and install shell completions
    generate_completions_from_executable(bin/"hot", "completions")
  end

  def caveats
    <<~EOS
      To get started with Hot:
        hot init myproject
        cd myproject
        hot dev

      Documentation: https://hot.dev/docs
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hot version")
  end
end
