class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.33/hot_3.0.33_macos_arm64.tar.gz"
      sha256 "91974a4eba2ad08564250c5d2dd455b7499fe36a5e0c993bcb0803d9be2fa465"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.33/hot_3.0.33_macos_x86_64.tar.gz"
      sha256 "1b190f95ffbeaa25d21ba6d551102b7accb3023e9fb8457c43aa53e9b4de5312"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.33/hot_3.0.33_linux_arm64.tar.gz"
      sha256 "b7e19248d6fd76a5e149a8ef33dea2fe368c7bf3296fe5e955dbfccd6784b57e"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.33/hot_3.0.33_linux_x86_64.tar.gz"
      sha256 "9551152c0f9811d7a9062200fdb9221e177050ef410008be64eb60ab12de3dfc"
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
