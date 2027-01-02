class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.2.1"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.1/CLIProxyAPI_8.2.1_darwin_aarch64.tar.gz"
    sha256 "5ca045593d656cf579e81626036101c10b91586d9f96acbf5f5ebef5cd64f0c7"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.2.1/CLIProxyAPI_8.2.1_darwin_amd64.tar.gz"
    sha256 "7c837f9665bf2ae844a6696ddfaf5f292cda6988992bd40cb9354a4c0b0144bc"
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
