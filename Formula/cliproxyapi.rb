class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.9"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_darwin_aarch64.tar.gz"
    sha256 "32e098b47a2879e210022f6fe58a1c9d7b602da6706d59fd2449ccae8cfc72c1"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.9/CLIProxyAPI_8.1.9_darwin_amd64.tar.gz"
    sha256 "65dc5dce1f1d94c87e9f6c1050438bc652da7628d570b3f6c2f44c7991b0fbb6"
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
