class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.13"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_darwin_aarch64.tar.gz"
    sha256 "353b042d28108547a2e8a1ea1b50b66fd04a9096681de4456f03df402ca40a8b"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.13/CLIProxyAPI_8.1.13_darwin_amd64.tar.gz"
    sha256 "5f8bea6c505b74ab219b67d380760a71f485d3180ec551dd953707fce214569a"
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
