cask "mcp-safari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "bfef144d690224b3853bdc0e299435dac4bfa1fa79d03a068e76e697153bbd49",
         intel: "182b28b8e6737d64cef16e54d43065882ede50bff023038e26318648119c536a"

  url "https://github.com/Epistates/MCPSafari/releases/download/v#{version}/MCPSafari-Extension-#{arch}.tar.gz"
  name "MCPSafari"
  desc "Native Safari browser automation via the Model Context Protocol"
  homepage "https://github.com/Epistates/MCPSafari"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MCPSafari.app"
  # The server ships inside the app from 0.5.0, so the two always match.
  binary "#{appdir}/MCPSafari.app/Contents/Helpers/mcp-safari"

  preflight_steps do
    # Stop running servers so they don't keep serving the old version. Matching
    # the process name leaves alone anything that only mentions mcp-safari, such
    # as an editor open on its config or a shell tailing its log.
    terminate_process "mcp-safari"
  end

  uninstall_preflight_steps do
    # MCP clients keep servers running after the app quits.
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
