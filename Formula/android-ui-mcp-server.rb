class AndroidUiMcpServer < Formula
  desc "Android MCP server with UI automation, WebView support, OCR and image recognition"
  homepage "https://github.com/b2bc-devkit/android-ui-mcp-server"
  version "3.3.5"
  license "GPL-3.0-or-later"

  on_macos do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.3.5/Android-UI-MCP-Server-3.3.5-macos-universal.tar.gz"
    sha256 "e5f32b6bc17e17865e67a1ee4b4f7fcc21643c87113099e293f1447b8c4d2ec2"
  end

  on_linux do
    url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.3.5/Android-UI-MCP-Server-3.3.5-linux-x64.tar.gz"
    sha256 "c691cacf242275b3717aed356aa90f8770db24dd6b5fcbf09a239dac4d598957"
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
