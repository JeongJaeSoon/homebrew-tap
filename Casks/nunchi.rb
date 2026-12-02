cask "nunchi" do
  version "0.1.0"
  sha256 "650a10d69d1169043730e0921610529541b052f9fe972e49dc075baad8434071"

  url "https://github.com/JeongJaeSoon/nunchi/releases/download/v#{version}/Nunchi-#{version}.zip"
  name "Nunchi"
  desc "Spaces and windows follow your gaze on stacked displays"
  homepage "https://github.com/JeongJaeSoon/nunchi"

  depends_on macos: ">= :sonoma"

  app "Nunchi.app"

  # Ad-hoc signed, not notarized: clear the download quarantine so Gatekeeper lets it open.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Nunchi.app"]
  end

  uninstall quit: "io.github.jeongjaesoon.nunchi"

  zap trash: "~/Library/Preferences/io.github.jeongjaesoon.nunchi.plist"

  caveats <<~EOS
    Open Nunchi, allow the camera, then turn it on in
    System Settings > Privacy & Security > Accessibility.
    After each update, turn it off and on again there: releases are ad-hoc signed.
  EOS
end
