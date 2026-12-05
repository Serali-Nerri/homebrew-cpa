class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.16"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_darwin_aarch64.tar.gz"
    sha256 "2e53cc6104a5d1c19c1bcd18819261732d3c8594161d29a9260a5d13cffc4fa6"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.16/CLIProxyAPI_8.1.16_darwin_amd64.tar.gz"
    sha256 "176f6e9cd64f92ba6578a668bba6cd45e033449cb3ab365b2f1fbe9e2461c1be"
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
