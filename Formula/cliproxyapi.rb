class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.12"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_darwin_aarch64.tar.gz"
    sha256 "690f5c6f3ce2380e6e9102bbf68394bf4297551df938e1be004cb4fe49601e40"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.12/CLIProxyAPI_8.1.12_darwin_amd64.tar.gz"
    sha256 "20e6739c9dc8000fbde4855dbbed98260042d8e65c8666b43350b959b5965cef"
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
