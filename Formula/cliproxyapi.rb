class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.29"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_darwin_aarch64.tar.gz"
    sha256 "cb86a78166cf96ba8f11dc350f729f7e72a66ec55af1f3bf0f4683d9b032b84f"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.29/CLIProxyAPI_8.1.29_darwin_amd64.tar.gz"
    sha256 "a5e402801a2e8151f27a6947578d551e314bdf4395e314d103d07c33921dc923"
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
