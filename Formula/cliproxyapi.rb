class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.17"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_darwin_aarch64.tar.gz"
    sha256 "275055a3e8e9e86a4d763534213ceca0db81df4f63b5274b8a854f5df3a7b498"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.17/CLIProxyAPI_8.1.17_darwin_amd64.tar.gz"
    sha256 "27210e8f07f0353f42fc598e68179ab6ee4dcc76c64a556dfd38c328d49edf73"
  end
  # END upstream release

  depends_on :macos

  def install
    bin.install "cli-proxy-api" => "cliproxyapi"
    pkgshare.install "config.example.yaml"
  end

  service do
    run [opt_bin/"cliproxyapi", "-config", etc/"cliproxyapi.conf"]
    keep_alive true
  end

  test do
    assert_path_exists pkgshare/"config.example.yaml"
    assert_match "CLIProxyAPI Version: #{version},", shell_output("#{bin}/cliproxyapi -h 2>&1")
  end
end
