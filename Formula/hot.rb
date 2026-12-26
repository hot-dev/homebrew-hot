class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.30/hot_3.0.30_macos_arm64.tar.gz"
      sha256 "e7b9eecf9481579716c58ca9cca287b7c4b3af40e1070ee1d451fb12593dfdce"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.30/hot_3.0.30_macos_x86_64.tar.gz"
      sha256 "3b1ffb505f5e3581821f3f6609a30a6f9f14bc4f5818fb110ea01a0a549a9fec"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.30/hot_3.0.30_linux_arm64.tar.gz"
      sha256 "598a838847ce14537cd3895b565984bfda24464c6939d482765776568b68cb99"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.30/hot_3.0.30_linux_x86_64.tar.gz"
      sha256 "b69782ed5d242dbf1def19600bcb6cec1092cc34d8d5bfaa1f4e3cd61259ce9e"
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
