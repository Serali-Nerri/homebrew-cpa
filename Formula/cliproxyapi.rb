class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.22"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_darwin_aarch64.tar.gz"
    sha256 "e4c14ff6d55c4e739c4767c9d2fbc3aab6c5f069ac6085ec38ec26f758a16ee3"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.22/CLIProxyAPI_8.1.22_darwin_amd64.tar.gz"
    sha256 "d3559ef31ec6436d4d54c9edf929a891d2e11e61b843b2dc19b8e3d5d712c336"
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
