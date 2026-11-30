class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.18/hot_3.0.18_macos_arm64.tar.gz"
      sha256 "788e19dd761f45028b6e879a5e2d951e8d11750397f5d4ff1258d4411d612264"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.18/hot_3.0.18_macos_x86_64.tar.gz"
      sha256 "703e2c41cb6f9d4e3afdf3c7007e9e47422d39a33102e708428df277d6b40b5e"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.18/hot_3.0.18_linux_arm64.tar.gz"
      sha256 "d8cd1b84c68b28af5a66e03fe7faba350011807bc2d1af2e19e4d4deebc31e38"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.18/hot_3.0.18_linux_x86_64.tar.gz"
      sha256 "b2e22157f70afcc2546e6fccd4507b2c4fd0f83feeafcdb17e2fc0ad3de9b277"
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
