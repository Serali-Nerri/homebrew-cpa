class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.30"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_darwin_aarch64.tar.gz"
    sha256 "51eb9dba29c3999411b51a853c5095e489fd93557fac675eb32aabdd925392c6"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.30/CLIProxyAPI_8.1.30_darwin_amd64.tar.gz"
    sha256 "b4ff26f75ed70cf7476a82bcf6a08c4dd701da528b0d0610a8774afd416975b5"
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
