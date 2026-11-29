cask "mcp-safari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "db697be325e89da3867856ff221dd1b67d4533c34430ad61cb8b8c5c94652fb4",
         intel: "9993c51df0a709ef6e9609ea3517293b1292f3234298712a6cb87ac1a62ad8eb"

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
    # Stop running servers so they don't keep serving the old version. Matching
    # the process name leaves alone anything that only mentions mcp-safari, such
    # as an editor open on its config or a shell tailing its log.
    terminate_process "mcp-safari"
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
