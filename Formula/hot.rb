class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.17/hot_3.0.17_macos_arm64.tar.gz"
      sha256 "c7ef2d01eb3ac375bb146ef9b586f9623144c459a85b1db8fc21e44a8d3250e3"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.17/hot_3.0.17_macos_x86_64.tar.gz"
      sha256 "7e7c67e51b12bb620477c549dafd49b0e58fc1460866d5e822547beb2e6b953e"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.17/hot_3.0.17_linux_arm64.tar.gz"
      sha256 "fac2ecc553f0b6590f4e4ddf0ea8ef5ccb3993b7a0e10d855dc3aa0b431bf1ae"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.17/hot_3.0.17_linux_x86_64.tar.gz"
      sha256 "2e81e5d50c506c6c5562a042f3d6570fba37e1155efd82ce0333df666ea5ca7c"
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
