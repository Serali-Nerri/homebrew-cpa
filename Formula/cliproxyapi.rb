class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.41"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_darwin_aarch64.tar.gz"
    sha256 "983718fc1c2abf39697fa1490a657f0ae5260028c3165d6fa8a11a6cf2fcc9fb"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.41/CLIProxyAPI_8.1.41_darwin_amd64.tar.gz"
    sha256 "4566b19e36e6a2e0ac1d3c7dc26bd9c99ebdd006427a6c7cb1e0a4a819bf754d"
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
