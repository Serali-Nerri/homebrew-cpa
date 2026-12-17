class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.31"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_darwin_aarch64.tar.gz"
    sha256 "e0e4f3a13b8d13306547d9b43e434f6c914695349eb3016261c89a164661c792"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.31/CLIProxyAPI_8.1.31_darwin_amd64.tar.gz"
    sha256 "a214d3cab24aeb27c53f745a4a9006f56592600eafee5289ac253803274194a4"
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
