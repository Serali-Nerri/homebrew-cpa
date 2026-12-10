class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.20"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_darwin_aarch64.tar.gz"
    sha256 "7d247127f44a30e0f120b45e0e7ec25514ff7b6bc4707816d8c81c989f72c8b3"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.20/CLIProxyAPI_8.1.20_darwin_amd64.tar.gz"
    sha256 "9d0008fffa08156ade6c9712eaf39800ed891b5ecd854e1115905470f5647b16"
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
