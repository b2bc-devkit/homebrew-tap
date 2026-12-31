class AndroidUiMcpServer < Formula
  desc "Android MCP server with UI automation, WebView support, OCR and image recognition"
  homepage "https://github.com/b2bc-devkit/android-ui-mcp-server"
  version "3.3.4"
  license "GPL-3.0-or-later"

  on_macos do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.3.4/Android-UI-MCP-Server-3.3.4-macos-universal.tar.gz"
    sha256 "0e99de16df0cdbc628140cff4e3f5a715b78ebd2eda23d06b2aecb3ab717bd38"
  end

  on_linux do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.3.4/Android-UI-MCP-Server-3.3.4-linux-x64.tar.gz"
    sha256 "3764f089bfa36616458df8d8df551d0c7456b7223cd1243579bdae8fee2ae2a6"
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
