class C3s < Formula
  desc "Kubernetes TUI client"
  homepage "https://github.com/guanchzhou/c3s"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.6.0/c3s-0.6.0-darwin-arm64.tar.gz"
      sha256 "3b2a217a92c4b7894cd965f94d5b84f777011e2e9ef54e7cd2f2f4b745e03688"
    end
    on_intel do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.6.0/c3s-0.6.0-darwin-amd64.tar.gz"
      sha256 "2c0ae6f72a00fce7bfd4cf91aff6ab0b95344cb686fd0520366a6700c78f8914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.6.0/c3s-0.6.0-linux-arm64.tar.gz"
      sha256 "1a54a868c5f1993b18b2925dea780f107ec3eb2ad27b31b024487b2decdda695"
    end
    on_intel do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.6.0/c3s-0.6.0-linux-amd64.tar.gz"
      sha256 "65acb26068af0ceaa5082077c74048017a945b9552235a0e5fc5cda8fc9a4643"
    end
  end

  def install
    libexec.install "c3s", "skins"
    bin.install_symlink libexec/"c3s"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/c3s --version 2>&1")
  end
end
