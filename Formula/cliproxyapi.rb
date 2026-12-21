class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.34"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_darwin_aarch64.tar.gz"
    sha256 "f4d549f0443ec07fe7b3df397796cd0343c367fa781429820d293efaa318fdeb"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.34/CLIProxyAPI_8.1.34_darwin_amd64.tar.gz"
    sha256 "b526f345caee70f03081e887053b475399b061392dd6660e47285142c6595745"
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
