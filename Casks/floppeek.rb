# The Homebrew cask, as scripts/release.sh writes it into gfazioli/homebrew-tap's
# Casks/floppeek.rb, with the version and the DMG's sha256 filled in.
cask "floppeek" do
  version "0.3.0"
  sha256 "a6412cb6416925ccc1bdf0d4085dfab9489f26241e77e78d6c4cf33543fe69a1"

  url "https://github.com/gfazioli/floppeek/releases/download/v#{version}/Floppeek-#{version}.dmg"
  name "Floppeek"
  desc "Quick Look previews and thumbnails for Amiga disk images"
  homepage "https://gfazioli.github.io/floppeek/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Floppeek.app"

  zap trash: [
    "~/Library/Containers/com.gfazioli.Floppeek.Preview",
    "~/Library/Containers/com.gfazioli.Floppeek.Thumbnail",
    "~/Library/Preferences/com.gfazioli.Floppeek.plist",
    "~/Library/Saved Application State/com.gfazioli.Floppeek.savedState",
  ]
end
