class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.23"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_darwin_aarch64.tar.gz"
    sha256 "f519c572bfaa06244e9ce9c2146255e6b628bd5f034138d8c983b2eb4b610619"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.23/CLIProxyAPI_8.1.23_darwin_amd64.tar.gz"
    sha256 "9dfebec66113bc611c247cf805aef5d5c62194475e16c016c83cf25cc2a17d2f"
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
