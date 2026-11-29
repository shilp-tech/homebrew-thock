cask "thock" do
  version "1.0.0"
  sha256 "87912184ca27b0602211f54961204e0b37d1018d77058cb7cccffce6c69a7135"

  url "https://github.com/shilp-tech/thock/releases/download/v#{version}/Thock-#{version}.zip"
  name "Thock"
  desc "Mechanical keyboard sounds for the keyboard you already have"
  homepage "https://github.com/shilp-tech/thock"

  depends_on macos: ">= :ventura"

  app "Thock.app"

  # Thock is not notarized; clear the download quarantine flag so it opens normally.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Thock.app"],
                   sudo: false
  end

  uninstall quit: "io.github.shilp-tech.thock"

  zap trash: [
    "~/Library/Logs/Thock.log",
    "~/Library/Preferences/io.github.shilp-tech.thock.plist",
  ]

  caveats <<~EOS
    Open Thock from Applications. It lives in the menu bar.
    On first launch, allow Input Monitoring in System Settings so it can hear keys.
  EOS
end
