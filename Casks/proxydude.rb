cask "proxydude" do
  version "0.2.4"
  sha256 "6e68c154a47a17904c1e0b32a3af16c6710970d9768f7057bc38d73e3f391a4f"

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
