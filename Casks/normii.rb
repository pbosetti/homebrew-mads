cask "normii" do
  version "0.8.2"
  sha256 "34ce7797cde0dc7812cf4917878dec4b32d6b4c90c4c547d85c6c1362d72057e"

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
