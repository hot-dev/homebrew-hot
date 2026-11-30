class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.19/hot_3.0.19_macos_arm64.tar.gz"
      sha256 "a3bff0b4e2d3cfdfe03e7f99c6e1cacb7c9e82c704512d1160ce2d3c1397e078"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.19/hot_3.0.19_macos_x86_64.tar.gz"
      sha256 "82aaeed2e24d477458c063c404878e3524778f7f1eafeff8b64bb35a7b71ced4"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.19/hot_3.0.19_linux_arm64.tar.gz"
      sha256 "37bc361fb6957dd93c3a954b7743369513d608028a95ac8b56f4fbf3c0be26d1"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.19/hot_3.0.19_linux_x86_64.tar.gz"
      sha256 "b92dc4d1fd1f9c0998f858506577b6c934254c98bf1d617c372cf261b4b37ee1"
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
