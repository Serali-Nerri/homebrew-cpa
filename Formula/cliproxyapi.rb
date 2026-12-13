class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.24"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_darwin_aarch64.tar.gz"
    sha256 "e8074bc69cb39540b8d7a1084a3fd62e2f08f3360b1f62d1d5d07fc49a147996"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.24/CLIProxyAPI_8.1.24_darwin_amd64.tar.gz"
    sha256 "d39ba85801327950070480d4731075e99bda4408b39284601f36efa582fa8387"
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
