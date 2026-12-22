class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.36"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_darwin_aarch64.tar.gz"
    sha256 "b7fd03cba8790098cf9462dfab4dfd4c39cf4df56ad784d93a2967130f60775e"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.36/CLIProxyAPI_8.1.36_darwin_amd64.tar.gz"
    sha256 "cd169ca21f184ec3800f92ea19a6219334750e6a37e41e7c16474a3b58591b3d"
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
