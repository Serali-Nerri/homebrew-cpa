class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.44"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_darwin_aarch64.tar.gz"
    sha256 "c3ad7cceabe39cc91a25af43c833b1cd9737e74eaaee479fc8f8d6ac03c871c6"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.44/CLIProxyAPI_8.1.44_darwin_amd64.tar.gz"
    sha256 "c0b3bc409db878303c9fbccbdf7026cd03445654b696e7b5a7e065527da25087"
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
