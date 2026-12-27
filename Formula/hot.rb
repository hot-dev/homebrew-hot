class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.32/hot_3.0.32_macos_arm64.tar.gz"
      sha256 "d7efd54a8133b1cb16b14598c97217a25f74b592cdab0a425d277f6eda9a2286"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.32/hot_3.0.32_macos_x86_64.tar.gz"
      sha256 "c02fc106583e294fb3d37e934f41fd3ef7fb5d91acd545a0b3efbbfdbf00be86"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.32/hot_3.0.32_linux_arm64.tar.gz"
      sha256 "7120f4ee5d94810dda0045aa3d37c0be10b747a56583bb39fd233fe33fa11f13"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.32/hot_3.0.32_linux_x86_64.tar.gz"
      sha256 "3b7b927dd3b4f67df8b4cb5379d6348656a507ab67611f31db4f113af8d6d983"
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
