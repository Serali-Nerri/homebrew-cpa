class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.38"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_darwin_aarch64.tar.gz"
    sha256 "7e32e3f66417e062242dff91dce29736133507a3f31e3767e582f4e0044da5fa"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.38/CLIProxyAPI_8.1.38_darwin_amd64.tar.gz"
    sha256 "adddb2930503be4761ff7bf6696e74b9c4ac60442e145e885be510ea111be2ce"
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
