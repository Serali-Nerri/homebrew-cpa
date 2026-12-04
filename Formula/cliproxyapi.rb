class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.15"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_darwin_aarch64.tar.gz"
    sha256 "88ad1563ce06045fa66695b74cfed5970347026b628b7c16eecc0ec8c812791d"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.15/CLIProxyAPI_8.1.15_darwin_amd64.tar.gz"
    sha256 "dc770ff9a08d7a68050b4564a5281f29d00a23b6e2e7bfcb506a55f20fd9a616"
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
