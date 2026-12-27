cask "deckcraft-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.21.0"
  sha256 arm64_linux:  "3dd23f9e44a1aa2e45976d81ad7e3b2ef3ce1aff6f7a6984ee101d2adf668ab5",
         x86_64_linux: "d2a1687892d614aa22e727b9b90d459ce563fc2709c7a3f47462cf70e164a65e"

  url "https://github.com/storytold/deckcraft/releases/download/v#{version}/deckcraft-#{version}-linux-#{arch}.tar.gz"
  name "DeckCraft"
  desc "Open-source, modern presentation and slide designer, built in pure Rust"
  homepage "https://getartcraft.com/apps/deckcraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  rename "deckcraft-#{version}-linux-#{arch}", "deckcraft-tmp"

  binary "bin/deckcraft"
  binary "bin/deckcraft-cli"
  artifact "share/applications/ai.storyteller.deckcraft.desktop",
           target: "#{Dir.home}/.local/share/applications/ai.storyteller.deckcraft.desktop"
  artifact "share/icons/hicolor/512x512/apps/ai.storyteller.deckcraft.png",
           target: "#{Dir.home}/.local/share/icons/ai.storyteller.deckcraft.png"

  preflight_steps do
    move_contents "deckcraft-tmp", "."
    remove "deckcraft-tmp", recursive: true

    mkdir_p ".local/share/applications", base: :home
    mkdir_p ".local/share/icons", base: :home
  end

  zap trash: "#{Dir.home}/.config/deckcraft"
end
