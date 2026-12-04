require_relative "../lib/github_private_release_download_strategy"

cask "android-ui-mcp-server" do
  version "3.0.0"
  sha256 "425020170957a5c0e92bcab066e3cee7d1054ba7fbe5bd7e40a034571be29b8f"

  url "https://github.com/b2bc-devkit/android-ui-mcp-server/releases/download/v3.0.0/Android-UI-MCP-Server-3.0.0-universal.zip", using: GitHubPrivateReleaseDownloadStrategy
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
