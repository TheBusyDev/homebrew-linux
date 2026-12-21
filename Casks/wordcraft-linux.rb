cask "wordcraft-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.21.0"
  sha256 arm64_linux:  "ccc5fe7b0b705c13dd7ab136f16a62689f58a7abbd85f3f98da9735488b3b0be",
         x86_64_linux: "c2528a92a18eed37bd19439323cf86fb67d05088b5c9ef925a5105c2e9b5dde7"

  url "https://github.com/storytold/wordcraft/releases/download/v#{version}/wordcraft-#{version}-linux-#{arch}.tar.gz"
  name "WordCraft"
  desc "Open-source, modern word processor, built in pure Rust"
  homepage "https://getartcraft.com/apps/wordcraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  rename "wordcraft-#{version}-linux-#{arch}", "wordcraft-tmp"

  binary "bin/wordcraft"
  binary "bin/wordcraft-cli"
  artifact "share/applications/ai.storyteller.wordcraft.desktop",
           target: "#{Dir.home}/.local/share/applications/ai.storyteller.wordcraft.desktop"
  artifact "share/icons/hicolor/512x512/apps/ai.storyteller.wordcraft.png",
           target: "#{Dir.home}/.local/share/icons/ai.storyteller.wordcraft.png"

  preflight_steps do
    move_contents "wordcraft-tmp", "."
    remove "wordcraft-tmp", recursive: true

    mkdir_p ".local/share/applications", base: :home
    mkdir_p ".local/share/icons", base: :home
  end

  zap trash: "#{Dir.home}/.config/wordcraft"
end
