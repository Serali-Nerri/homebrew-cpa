class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.2.0"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_darwin_aarch64.tar.gz"
    sha256 "d882f85dfd0c3d37c4cb25d64abe2567d2cb36d23a397c0ea1673e9b96add385"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.0/CLIProxyAPI_8.2.0_darwin_amd64.tar.gz"
    sha256 "b290fd1361e04eee118649d58b3125f954f431bcc9a9e0d908a9575c01674ba6"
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
