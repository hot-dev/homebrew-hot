class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.26/hot_3.0.26_macos_arm64.tar.gz"
      sha256 "5b52f52b53788b0db76742a9688524ba75d9ac9f2b136f73332a35eeae7aad8c"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.26/hot_3.0.26_macos_x86_64.tar.gz"
      sha256 "be8e763a055a241d3597f7936218de5996744b59edb5923f41d2697b0b042774"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.26/hot_3.0.26_linux_arm64.tar.gz"
      sha256 "9ff5b3d4698aea65d665e1075e1c0302ca92f904882e33758ab9e94475bc1ea4"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.26/hot_3.0.26_linux_x86_64.tar.gz"
      sha256 "203981784eee0d151c749b1e699036a8f42ac6cdd8876485823920a8cd4afd35"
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
