class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.19"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_darwin_aarch64.tar.gz"
    sha256 "aeff63f6dbaa4caf5ab54f89e5058e9a670cf3f25f5dc41e97958e609620ee82"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.19/CLIProxyAPI_8.1.19_darwin_amd64.tar.gz"
    sha256 "fdcbd9f301e4c0f5c31c95791d38289a48883c7a6c8771b6a580507ec5f5fff5"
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
