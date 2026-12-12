class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.24/hot_3.0.24_macos_arm64.tar.gz"
      sha256 "53a2dda44bc21f1a324837557ce2a32fdd13fe25fda71ac980feef0626484570"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.24/hot_3.0.24_macos_x86_64.tar.gz"
      sha256 "7cfca0116f5e731bb0415ea030932d6ca1153c0096f42bac7cf99d82938df59d"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.24/hot_3.0.24_linux_arm64.tar.gz"
      sha256 "3767c764760574b8c90e1049f69dfc4da075dd7b9d32b08fd80acca4de974b54"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.24/hot_3.0.24_linux_x86_64.tar.gz"
      sha256 "a7953a0dcaf18b048c8cc5340cfba9881a88b13b9063c18efafefffffdbf3e27"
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
