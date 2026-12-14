class Cliproxyapi < Formula
  desc "Run CLIProxyAPI as a local API service"
  homepage "https://github.com/router-for-me/CLIProxyAPI"
  license "MIT"

  # BEGIN upstream release
  version "8.1.26"

  on_arm do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_darwin_aarch64.tar.gz"
    sha256 "39eafe84009dd38cc18c834b35193ee0c602766da2060545760616af9da8ddfb"
  end

  on_intel do
    url "https://github.com/router-for-me/CLIProxyAPI/releases/download/v8.1.26/CLIProxyAPI_8.1.26_darwin_amd64.tar.gz"
    sha256 "270bd87b189faa2935a9878ae1b2950332713aa861836b2a8cef711336f84b8f"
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
