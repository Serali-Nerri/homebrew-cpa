class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.37"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_darwin_aarch64.tar.gz"
    sha256 "2b738c49af3e391e7bc6dd64148e03145fa080bd663bc97567dfc5b1aac34537"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.37/CLIProxyAPI_8.1.37_darwin_amd64.tar.gz"
    sha256 "559d9342e5b2956935b7c68ac6b5dab1a399d88b8356f58972a9779a301b3187"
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
