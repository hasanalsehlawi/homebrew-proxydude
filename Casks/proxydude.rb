cask "proxydude" do
  version "0.2.5"
  sha256 "bb1ff123dfc541ee5843ac5cb916e3edf5f7e04baadd9cf5634e8621c06deed7"

  url "https://github.com/hasanalsehlawi/ProxyDude/releases/download/v#{version}/ProxyDude.dmg"
  name "ProxyDude"
  desc "Open-source HTTP/HTTPS debugging proxy"
  homepage "https://github.com/hasanalsehlawi/ProxyDude"

  app "ProxyDude.app"

  # The app is ad-hoc signed and not notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ProxyDude.app"]
  end

  zap trash: "~/Library/Application Support/dev.proxydude.app"
end
