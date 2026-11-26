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
      url "https://github.com/guanchzhou/c3s/releases/download/v0.5.2/c3s-0.5.2-darwin-arm64.tar.gz"
      sha256 "80dac04913bc8a33c93c6b0ebb9399e3ad2027c5d6316dadd06562422f49fb8c"
    end
    on_intel do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.5.2/c3s-0.5.2-darwin-amd64.tar.gz"
      sha256 "93e4396768a67702aa976b5bca4b98b8f5411b936748c158bb1fd6f90c63e659"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.5.2/c3s-0.5.2-linux-arm64.tar.gz"
      sha256 "826115a387f9eb33ee12abdf2ee7f1d28c3d59b4c5d7a19073aa96f76d8d6d33"
    end
    on_intel do
      url "https://github.com/guanchzhou/c3s/releases/download/v0.5.2/c3s-0.5.2-linux-amd64.tar.gz"
      sha256 "4b711eb1498d4494e95dc93b8abbe7c51b08f4571ae16fc4b9a9ebbdf43da2b4"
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
