class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.32"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_darwin_aarch64.tar.gz"
    sha256 "56b6eb8c1bcc74d72d9f1e3bc475fdd78aa09deff8caa011832a4953551acc87"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.32/CLIProxyAPI_8.1.32_darwin_amd64.tar.gz"
    sha256 "b6c2d092da74ad57c1f475f789955ffced86099aacae40b4df553df9101bcc02"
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
