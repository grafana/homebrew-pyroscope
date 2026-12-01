# Do not edit .rb file manually, edit .rb.tpl instead
class Profilecli < Formula
  desc "Open source continuous profiling software"
  homepage "https://grafana.com/oss/pyroscope/"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.0/profilecli_2.5.0_darwin_amd64.tar.gz"
      sha256 "108d11fd62969ea351834d2089d70ed4d1ce47a813eb1ee5f455177ec1be4164"

      define_method :install do
        bin.install "profilecli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.0/profilecli_2.5.0_darwin_arm64.tar.gz"
      sha256 "e0c9aff8f00e9b593826618f5d9b9f7aebd69c5afc6d3540f1b48620f3ae72fe"

      define_method :install do
        bin.install "profilecli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.0/profilecli_2.5.0_linux_amd64.tar.gz"
      sha256 "8039a6ea0a6c135fbc2865e0c08df373d372d1cacd9fac63eed52caf1b5b843e"

      define_method :install do
        bin.install "profilecli"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/grafana/pyroscope/releases/download/v2.5.0/profilecli_2.5.0_linux_arm64.tar.gz"
      sha256 "174ed7a94d7ccde86fa6399fc8c5e7a72c8a6ac7aba810921ec220818409c772"

      define_method :install do
        bin.install "profilecli"
      end
    end
  end

  test do
    system bin/"profilecli", "--version"
  end
end
