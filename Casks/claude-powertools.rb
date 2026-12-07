cask "claude-powertools" do
  version "1.0.11"
  sha256 "0638ed74bd2165a24c0acfb53f87f4b3162bed4eeb3133f2a401a8e516b8eb37"

  url "https://github.com/navneetbind/claude-powertools/archive/refs/tags/v#{version}.tar.gz"
  name "Claude PowerTools"
  desc "Browse, move and back up Claude chats, memory and MCP; manage multiple Claude instances"
  homepage "https://github.com/navneetbind/claude-powertools"

  depends_on macos: :monterey

  # One stdlib-only Python file (web UI and helper scripts are inside it).
  # A cask, not a formula: nothing is compiled, so it installs even when the
  # Mac's Xcode / Command Line Tools are older than Homebrew wants.
  binary "claude-powertools-#{version}/dist/powertools"

  # People who first installed with the old git-clone + install.sh route have a
  # copy in ~/.local/bin, which comes BEFORE brew's on PATH and would shadow every
  # upgrade. Remove it (and the old launcher app) - but only if it really is ours.
  preflight_steps do
    terminate_process "[/ ]powertools(\\.py)?( serve.*)?$", match: :full
    remove ".local/bin/powertools", base: :home, content_contains: "Claude PowerTools"
    if_path_exists "Applications/Claude PowerTools.app/Contents/MacOS/powertools", base: :home do
      remove "Applications/Claude PowerTools.app", base: :home, recursive: true
    end
  end

  caveats <<~EOS
    Start the dashboard:
      powertools open
    Claude instances, updates and fixes are under "Instances" in the dashboard.
  EOS
end
