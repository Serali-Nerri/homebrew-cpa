class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.18"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_darwin_aarch64.tar.gz"
    sha256 "dedbb5b69e4f84dfc3624a9f3daff60b185df7e88c358c42948fe858b0cbaafb"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.18/CLIProxyAPI_8.1.18_darwin_amd64.tar.gz"
    sha256 "0d964c9d6ead108f9e95a2d5637bb77b17e991b14506f51b5625151d191cb136"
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
