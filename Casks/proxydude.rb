cask "proxydude" do
  version "0.2.3"
  sha256 "64ec6532f6b7fa5fac65191fdc563e19bbcfedbd86559ee3832a7147b65afb08"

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
