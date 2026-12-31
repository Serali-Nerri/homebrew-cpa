class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.43"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_darwin_aarch64.tar.gz"
    sha256 "80a650fde854bfc77697a1d97c0cb4341f2f5eb694b2c54b726929f903557e97"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.43/CLIProxyAPI_8.1.43_darwin_amd64.tar.gz"
    sha256 "9fbfe1ea60a7486a1ea0d6dbb580e6457de02d4031ee81b5555e15669aaec78f"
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
