class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.31/hot_3.0.31_macos_arm64.tar.gz"
      sha256 "96e45b47c5291bc9158ef9fe4ec3a02d77742366a730d4e69b872a9ea136c8ca"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.31/hot_3.0.31_macos_x86_64.tar.gz"
      sha256 "f37c5b7a9dc8a3865262b257194a9d5d405b02853674835bb838085759a8a329"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.31/hot_3.0.31_linux_arm64.tar.gz"
      sha256 "22fcf55e5521afa2b6afaeb71aa7b134a6a1e9cd8af847cea6c6c4fb5509386b"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.31/hot_3.0.31_linux_x86_64.tar.gz"
      sha256 "7d938ea4366d9ff9b5d3081a978ecc716049b05d875bc099992779669e4d2e92"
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
