class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.11"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_darwin_aarch64.tar.gz"
    sha256 "4994f1238622e926bc2434ae4491d5bcadc1153726bc389da638d915de7d6ae4"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.11/CLIProxyAPI_8.1.11_darwin_amd64.tar.gz"
    sha256 "9ed9d7baa7ffa1adbfbd8805f276c1e35dc0f93616d26431ae5198ca6be18113"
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
