class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.33"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_darwin_aarch64.tar.gz"
    sha256 "8d492d38b79cd442cdb7898412b11d06fb515985855a6f4707959061728a9038"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.33/CLIProxyAPI_8.1.33_darwin_amd64.tar.gz"
    sha256 "501bb69d9a5e07b344b8af2287b963ddcaef9af88f58051df162a02c80d2845d"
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
