class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.25/hot_3.0.25_macos_arm64.tar.gz"
      sha256 "7bd01c51103e3bfb8dbe9e03ed3b154b746800337e21d74a468ad211a314a878"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.25/hot_3.0.25_macos_x86_64.tar.gz"
      sha256 "fb297fe7045fffd1d6244c5a9f308b8c026745d764aac34298890dbf89ae892f"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.25/hot_3.0.25_linux_arm64.tar.gz"
      sha256 "82c9117d04b1ceb2c8bc3543142b754ffbb47ed1d9092c88380d1d24d680dfbc"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.25/hot_3.0.25_linux_x86_64.tar.gz"
      sha256 "e6b39820b9fb67278974d6c10e1ddbd4a515629651d909cde386265df8373f8f"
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
