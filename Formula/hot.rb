class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.29/hot_3.0.29_macos_arm64.tar.gz"
      sha256 "148fabe2a946db753f1898e8748d2c8a6f286c9cb9728398412b45a816afcde9"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.29/hot_3.0.29_macos_x86_64.tar.gz"
      sha256 "680eaf18d29ebeee9b7aa419d7a4dd01d725955c55cae454b87c306103470145"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.29/hot_3.0.29_linux_arm64.tar.gz"
      sha256 "3f34c549c365a53b3585d3feadb4f42bd5286cc9ac1c7ac7c4b9a7ec91e2eb46"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.29/hot_3.0.29_linux_x86_64.tar.gz"
      sha256 "b2f2412ad9f46f485f2a6d8db5b8c4fe1f8c1a62339fd0f4f51042870424f503"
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
