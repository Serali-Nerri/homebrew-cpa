class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.35"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_darwin_aarch64.tar.gz"
    sha256 "0e5ecd8c327bdc2a29509b960d204d82ac0833ddef24e3e09dec38dcb0ad9671"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.35/CLIProxyAPI_8.1.35_darwin_amd64.tar.gz"
    sha256 "199054591ebba64c36c910b19a25f22cb6cec65acd9fece32b135c345f95dd69"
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
