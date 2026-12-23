class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.28/hot_3.0.28_macos_arm64.tar.gz"
      sha256 "b3b612c1562225629eeda504631ab9e51c0648722ddace513db1dfe6eea8938a"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.28/hot_3.0.28_macos_x86_64.tar.gz"
      sha256 "b199bdbb3c8265a74e544c833d894c6cb0b361582a7081586f4954ac7a276b7a"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.28/hot_3.0.28_linux_arm64.tar.gz"
      sha256 "7d133c30ad58ef0a7c9d9a935e9f17c1da73ce16be8b57148731d4fb83eab6d8"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.28/hot_3.0.28_linux_x86_64.tar.gz"
      sha256 "238dc6f584e3e33da8a5ecd5445545fd25ae92c98932315dcecb0b0e2adef090"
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
