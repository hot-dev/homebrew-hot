class Hot < Formula
  desc "Hot programming language and runtime"
  homepage "https://hot.dev"
  version "3.0.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.hot.dev/releases/3.0.23/hot_3.0.23_macos_arm64.tar.gz"
      sha256 "1d6cdbddad4fe981115ae798a7c78465d0832d058b6653f73dd758424cfe0517"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.23/hot_3.0.23_macos_x86_64.tar.gz"
      sha256 "f1be0d490bc3fa22dca3ac1aec593a1c16428d98a4ba69783d2647b5f6968e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://get.hot.dev/releases/3.0.23/hot_3.0.23_linux_arm64.tar.gz"
      sha256 "353cdf5516820c31c9aec0f1d58fec1d8e389c02eba3f63a796ad30ad4c04f1e"
    end
    on_intel do
      url "https://get.hot.dev/releases/3.0.23/hot_3.0.23_linux_x86_64.tar.gz"
      sha256 "faad2be640ea2a762b618fd210d652064ef0891462a7b11776ae81a6ba433603"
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
