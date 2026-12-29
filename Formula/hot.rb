class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.34/hot_3.0.34_macos_arm64.tar.gz"
      sha256 "daf5c29ab12cc96e68bef25fff7c119bf351020a88f6ee585ecbfba17e2212a8"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.34/hot_3.0.34_macos_x86_64.tar.gz"
      sha256 "377e7216e1342476faeb7f6cdf2225c4f08b7a10a935803573f71a817a75f5f3"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.34/hot_3.0.34_linux_arm64.tar.gz"
      sha256 "912c596071d17920c1017099266b803afbc4c641e8846f75e95b308c372d0549"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.34/hot_3.0.34_linux_x86_64.tar.gz"
      sha256 "a7c00f1a7851746d8864c40718dc0c741fe07716dca8817e11b5f97c1aa0d1f9"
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
