cask "clicklight" do
  version "0.17.1"
  sha256 "269ef8ff756ca5a03f386a87df204aa00ee41bd9a7d6599ae1d24b20eb41ac45"

  url "https://github.com/aurorascharff/ClickLight/releases/download/v#{version}/ClickLight.zip"
  name "ClickLight"
  desc "Highlight mouse clicks for live demos and screen sharing"
  homepage "https://github.com/aurorascharff/ClickLight"

  auto_updates true
  depends_on :macos

  app "ClickLight.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/ClickLight.app"]
  end

  zap trash: "~/Library/Preferences/com.aurorascharff.ClickLight.plist"
end
