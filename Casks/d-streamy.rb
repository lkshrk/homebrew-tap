cask "d-streamy" do
  version "2.0.5"
  sha256 "e7339dafae5bc8639348b609c3f28dc0230f487517029800e58957de461a8521"

  url "https://github.com/lkshrk/d-streamy/releases/download/v#{version}/D-Streamy-#{version}-macos-universal.zip"
  name "D-Streamy"
  desc "Menu bar app that streams any macOS window to a Discord voice channel"
  homepage "https://github.com/lkshrk/d-streamy"

  depends_on macos: :sonoma

  app "D-Streamy.app"

  # The dstreamy CLI and the OBS plugin share this config dir, so zap removes their accounts too.
  zap trash: [
    "~/Library/Application Support/me.harke.dstreamy",
    "~/Library/Preferences/me.harke.d-streamy.plist",
  ]
end
