cask "proxydude" do
  version "0.2.8"
  sha256 "9180fced87a2bee586cba9a00aa457c7f17d7c712139f64ca35122e20c19631e"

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
