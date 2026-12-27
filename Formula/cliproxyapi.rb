class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.39"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_darwin_aarch64.tar.gz"
    sha256 "f8fbb76cb3557f8cd4fa7b0770bb327016f825a71e0accccb04e32e7d2080a90"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.39/CLIProxyAPI_8.1.39_darwin_amd64.tar.gz"
    sha256 "df26df036aaea9a28ae29fd30496e91ce0a433c4d5b8c5341d3e3a2f12121c41"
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
