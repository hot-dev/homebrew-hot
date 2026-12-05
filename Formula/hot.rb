class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.22/hot_3.0.22_macos_arm64.tar.gz"
      sha256 "e14f2f000e42699d851dde7171a7b6e65b363a28f117c062a358bce1a451f126"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.22/hot_3.0.22_macos_x86_64.tar.gz"
      sha256 "5d7c019f28ec0446d531d11cba8fc784d89fac37b27ae32cd1f946f0a1a5b527"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.22/hot_3.0.22_linux_arm64.tar.gz"
      sha256 "fa1d7e350ecb1904b17759ac9f817b15f10db9c874109ee8461666b6836772fc"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.22/hot_3.0.22_linux_x86_64.tar.gz"
      sha256 "9cd0c0d621080fd8aa24aa2c3fdd4ef881ccf38c0ba6e3dd24578397fee8de19"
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
