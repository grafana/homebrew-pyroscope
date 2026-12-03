# Do not edit .rb file manually, edit .rb.tpl instead
class Profilecli < Formula
  desc "Open source continuous profiling software"
  homepage "https://grafana.com/oss/pyroscope/"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.1/profilecli_2.5.1_darwin_amd64.tar.gz"
      sha256 "26a6e3be054ceb165ebcc29c8bc7231b4047394ddf04995dc5330fe232d6c94e"

      define_method :install do
        bin.install "profilecli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.1/profilecli_2.5.1_darwin_arm64.tar.gz"
      sha256 "da82ae42dee4c57b6ed0deb91804b125943a7d189f4be0f0a171121fcb10e58d"

      define_method :install do
        bin.install "profilecli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.1/profilecli_2.5.1_linux_amd64.tar.gz"
      sha256 "7855959655601f0f564949252b1e249dce4a99c2864c613302be96f1b63e48a1"

      define_method :install do
        bin.install "profilecli"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.1/profilecli_2.5.1_linux_arm64.tar.gz"
      sha256 "72c4b4e423e2e4d2601ad912bd0ac848a63e2a95a166e83f8d4bedef8cb71569"

      define_method :install do
        bin.install "profilecli"
      end
    end
  end

  test do
    system bin/"profilecli", "--version"
  end
end
