class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.28"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_darwin_aarch64.tar.gz"
    sha256 "e49c57565287d3a3c0df80245a75157a84d79dc727e081b0d13468fb75b18a44"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.28/CLIProxyAPI_8.1.28_darwin_amd64.tar.gz"
    sha256 "00c6a4de48f161c746e3bea4ae70f7f7af93627aa1762c606b5c47b756076303"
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
