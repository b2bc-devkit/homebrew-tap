class AndroidUiMcpServer < Formula
  desc "Android MCP server with UI automation, WebView support, OCR and image recognition"
  homepage "https://github.com/b2bc-devkit/android-ui-mcp-server"
  version "3.2.10"
  license "GPL-3.0-or-later"
  url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.2.10/Android-UI-MCP-Server-3.2.10-macos-universal.tar.gz"
  sha256 "47015f0bc6635e212f3600612feefb332a95043ef7c0efc6bfb8ac7be3266ef1"

  def install
    bin.install "android-ui-mcp-server"
    bin.install "android-mcp-proxy"
  end

  def caveats
    <<~EOS
      Migrating from the retired cask? Uninstall it first:
        brew uninstall --cask android-ui-mcp-server

      Start the tray app now and at login:
        brew services start android-ui-mcp-server
    EOS
  end

  service do
    run [opt_bin/"android-ui-mcp-server"]
    keep_alive true
    log_path var/"log/android-ui-mcp-server.log"
    error_log_path var/"log/android-ui-mcp-server.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/android-mcp-proxy --version")
  end
end
