cask "normii" do
  version "0.8.0"
  sha256 "daba683eea402e97d97b6952f95083f50bef1b7b3f9ddef9e9b761a8acb57ea9"

  url "https://github.com/pbosetti/Normii/releases/download/v#{version}/Normii-v#{version}.dmg"
  name "Normii"
  desc "Menu bar companion for Norwii N95s Pro and Arduino Nesso N1 presenters"
  homepage "https://github.com/pbosetti/Normii"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Normii.app"

  uninstall quit: "it.bosetti.Normii"

  zap trash: "~/Library/Preferences/it.bosetti.Normii.plist"

  caveats <<~EOS
    Normii is not notarized. If macOS blocks the first launch, click "Open Anyway"
    in System Settings > Privacy & Security.

    Normii asks for Input Monitoring, Accessibility and (for the magnifier)
    Screen Recording permissions. Quit Norwii Presenter before running it.
  EOS
end
