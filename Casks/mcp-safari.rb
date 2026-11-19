cask "mcp-safari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.2"
  sha256 arm:   "1e096262d921f89ef6a86a70b27cf6c3419a6872618a015eb52e3c769efd54e1",
         intel: "09b49a98e570a9ac5f1bf71e3bb8ad48aa5e4bebff50ffeaccb7e451894287fb"

  url "https://github.com/Epistates/MCPSafari/releases/download/v#{version}/MCPSafari-Extension-#{arch}.tar.gz"
  name "MCPSafari"
  desc "Native Safari browser automation via the Model Context Protocol"
  homepage "https://github.com/Epistates/MCPSafari"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "epistates/tap/mcp-safari-server"
  depends_on macos: :sonoma

  app "MCPSafari.app"

  preflight_steps do
    # Kill running servers so the upgrade can replace the binary cleanly
    terminate_process "mcp-safari", match: :full
  end

  uninstall quit: "com.epistates.MCPSafari"

  zap trash: [
    "~/.config/mcp-safari",
    "~/Library/Application Scripts/com.epistates.MCPSafari",
    "~/Library/Application Scripts/com.epistates.MCPSafari.Extension",
    "~/Library/Application Support/MCPSafari",
    "~/Library/Containers/com.epistates.MCPSafari",
    "~/Library/Containers/com.epistates.MCPSafari.Extension",
  ]

  caveats <<~EOS
    Open MCPSafari.app once so Safari picks up the extension, then enable it in
    Safari > Settings > Extensions > MCPSafari Extension.

    Allow each site your agent needs from the MCPSafari button in Safari's
    toolbar, which shows a "!" while a site is waiting. Safari doesn't ask by
    itself. "Always Allow on Every Website" in the extension's settings allows
    them all at once.

    Configure your MCP client:

      {
        "mcpServers": {
          "mcp-safari": {
            "command": "mcp-safari"
          }
        }
      }
  EOS
end
