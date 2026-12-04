class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.20/hot_3.0.20_macos_arm64.tar.gz"
      sha256 "eab9f9ee5bf72589fb9c627b51b12542ca0a1a5581ea777c0204feb9819bdd6d"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.20/hot_3.0.20_macos_x86_64.tar.gz"
      sha256 "6197c4570bc877141711b0fc1025ea47968fc0169162d669544156f732a99201"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.20/hot_3.0.20_linux_arm64.tar.gz"
      sha256 "8bc40915292ce47c2787e2e5c63c3de420a0f5417e39c1d109db7d9e485ebce1"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.20/hot_3.0.20_linux_x86_64.tar.gz"
      sha256 "fda312e413b2324ffe98b4adcfda638d2ac5a5ab75519246fc57a17f43f401a6"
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
