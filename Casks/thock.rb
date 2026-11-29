cask "thock" do
  version "1.0.1"
  sha256 "bf3e6daa2802af9a01d3cbdcc207c3d863229db11b2c0caab6e00fd6bf5a0ea7"

  url "https://github.com/shilp-tech/thock/releases/download/v#{version}/Thock-#{version}.zip"
  name "Thock"
  desc "Mechanical keyboard sounds for the keyboard you already have"
  homepage "https://thock-mac.vercel.app/"

  depends_on macos: :ventura

  app "Thock.app"

  # Thock is not notarized; clear the download quarantine flag so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Thock.app"]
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
