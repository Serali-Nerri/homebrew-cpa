class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.27"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_darwin_aarch64.tar.gz"
    sha256 "04b2f0fba8ee619fb6b4cd23322c590f2396328282697a599d7a55eb3b21874d"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.27/CLIProxyAPI_8.1.27_darwin_amd64.tar.gz"
    sha256 "53ee6c815cd6795a9a2e7e9ed1259e711362629a406cfb7e7fc05bd2fd8aacf8"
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
