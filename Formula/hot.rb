class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.27/hot_3.0.27_macos_arm64.tar.gz"
      sha256 "508ee02a8b0c061581c11b3de57bcdb924f57c1738f1a93d8bd1821fb339be51"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.27/hot_3.0.27_macos_x86_64.tar.gz"
      sha256 "99b99d0279973e6d20851a64ab9fb75e1775a4adcfeb2e0133b396dee55a78df"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.27/hot_3.0.27_linux_arm64.tar.gz"
      sha256 "cd0c60833ab1ba8eaaca1dfbe9cf03cc22bacae4ebb87d054f4f1907b31db731"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.27/hot_3.0.27_linux_x86_64.tar.gz"
      sha256 "de0993cc41a4a41b42f47480a1056895c3e9f5a501e93c8ffad08c0acb414fb6"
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
