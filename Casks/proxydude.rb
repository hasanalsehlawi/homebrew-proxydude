cask "proxydude" do
  version "0.2.7"
  sha256 "57a204a85f01cf92151f4ac465ebd4e4e7002578b76bb977b2364e05ce7469c0"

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
