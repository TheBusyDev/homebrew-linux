cask "deckcraft-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.20.0"
  sha256 arm64_linux:  "f0a66c96490484d99cdcd1c2079ee378551e45171f12e1e54beb3b8387b8fea4",
         x86_64_linux: "3ba276cb994b598aa20dfc3d32aaa39a025deeac59aeaba2c55c120b07d920c8"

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
