class AndroidUiMcpServer < Formula
  desc "Android MCP server with UI automation, WebView support, OCR and image recognition"
  homepage "https://github.com/b2bc-devkit/android-ui-mcp-server"
  version "3.2.17"
  license "GPL-3.0-or-later"

  on_macos do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.2.17/Android-UI-MCP-Server-3.2.17-macos-universal.tar.gz"
    sha256 "ca10691e6fee0716ac257b57b55f094cf789c5f862d2d43f75e07647e7f8afef"
  end

  on_linux do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.2.17/Android-UI-MCP-Server-3.2.17-linux-x64.tar.gz"
    sha256 "9b04c3e05fb7267fcabfbbff0a9d0bf5a06f15372cf763380bf4ffea2e151731"
  end

  def install
    bin.install "android-ui-mcp-server"
    bin.install "android-mcp-proxy"
  end

  def caveats
    if OS.mac?
      <<~EOS
        Migrating from the retired cask? Uninstall it first:
          brew uninstall --cask android-ui-mcp-server

        Start the tray app now and at login:
          brew services start android-ui-mcp-server
      EOS
    else
      <<~EOS
        The tray app links the system GTK/WebKit libraries:
          Debian/Ubuntu: sudo apt install libwebkit2gtk-4.1-0 libayatana-appindicator3-1
          Fedora:        sudo dnf install webkit2gtk4.1 libayatana-appindicator-gtk3

        Start the tray app now and at login:
          brew services start android-ui-mcp-server
      EOS
    end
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
