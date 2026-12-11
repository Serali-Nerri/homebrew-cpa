class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.21"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_darwin_aarch64.tar.gz"
    sha256 "3a5b7fe53f4d192794439d7b956ac2e73333d46a0ccd2f4482fb964ced8ca958"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.21/CLIProxyAPI_8.1.21_darwin_amd64.tar.gz"
    sha256 "e042fe6bfb52967c5e050ce903f121cd3588772476035e0d8c0ff90f6c220e9b"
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
