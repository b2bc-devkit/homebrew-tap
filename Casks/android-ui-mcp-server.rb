require_relative "../lib/github_private_release_download_strategy"

cask "android-ui-mcp-server" do
  version "3.1.1"
  sha256 "21865150d2442623e3ba26873b8b1bb4d4804df81821520eeea5eea11d365f77"

  url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.1.1/Android-UI-MCP-Server-3.1.1-universal.zip", using: GitHubPrivateReleaseDownloadStrategy
  name "Android UI MCP Server"
  desc "Android MCP server with UI automation, WebView support, OCR and image recognition"
  homepage "https://github.com/b2bc-devkit/android-ui-mcp-server"

  app "Android UI MCP Server.app"
  binary "android-mcp-proxy"

  zap trash: [
    "~/.android-mcp-server",
    "~/Library/Application Support/AndroidMCPServer",
    "~/Library/Application Support/com.androidmcp.uiserver",
    "~/Library/Caches/com.androidmcp.uiserver",
    "~/Library/Preferences/com.androidmcp.uiserver.plist",
    "~/Library/Saved Application State/com.androidmcp.uiserver.savedState",
  ]
end
