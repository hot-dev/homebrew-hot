class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.35/hot_3.0.35_macos_arm64.tar.gz"
      sha256 "8742f7251913c6ac2d870ec930bb6a14b1308ebe02eab5f2678ed97ca9702fc1"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.35/hot_3.0.35_macos_x86_64.tar.gz"
      sha256 "9730d6593252af3ad7e4ad712ad300622a1dbba6e2dd11a58e9cc09545e4b245"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.35/hot_3.0.35_linux_arm64.tar.gz"
      sha256 "6b0d445f6a1a41af9d01f141d39910d4fe1edf1b542ed823f2dbf7a1119c78b6"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.35/hot_3.0.35_linux_x86_64.tar.gz"
      sha256 "c7561362823b268ec4f9eb0f0d52a69b2aac85c7bb7bac9aaf39a3dba869a1f0"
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
