class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.25"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_darwin_aarch64.tar.gz"
    sha256 "224a20398e16925af16285773f336bb04bfcce6f67d52c51fbcb67d55d448de4"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.25/CLIProxyAPI_8.1.25_darwin_amd64.tar.gz"
    sha256 "e9832ba9ce897ed5214ded35995b19e4697548743f0d3cd51a844352a9ddf987"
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
