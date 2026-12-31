class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.42"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_darwin_aarch64.tar.gz"
    sha256 "d900780ddf294921385534dbc660f4499ed2939809b97e62fd44ff14db08e060"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.42/CLIProxyAPI_8.1.42_darwin_amd64.tar.gz"
    sha256 "324cb7b5c12d0ac1d9d6c2d4c1ec81c4f5461a9a48e1f0b28647be63c569c954"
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
