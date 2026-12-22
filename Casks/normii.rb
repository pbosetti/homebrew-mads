cask "normii" do
  version "0.8.1"
  sha256 "0a31710556f20c6bd8537ae75241e20da971a3ab86583ad3e0d02d74a8001e12"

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
