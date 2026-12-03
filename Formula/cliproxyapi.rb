class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.14"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_darwin_aarch64.tar.gz"
    sha256 "f7fc2bd57ce0e7f7b73712eecd16185fab0361c3c8708a202ad26016004c2f0e"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.14/CLIProxyAPI_8.1.14_darwin_amd64.tar.gz"
    sha256 "3edb28dcbd4a08f126d3f73a910ffa689ba9e91224ed0d76ceee7988f8762391"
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
