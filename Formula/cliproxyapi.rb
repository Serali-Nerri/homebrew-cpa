class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.40"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_darwin_aarch64.tar.gz"
    sha256 "3a1331d5d78dc5388e4ca10a847157d4c3f18e721f139476c69cc685ce5f329e"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.40/CLIProxyAPI_8.1.40_darwin_amd64.tar.gz"
    sha256 "3eb6924fd7e4d435b0dd5d1658ee757d22d77045ea0ed28c3dabb61f883d1a56"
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
