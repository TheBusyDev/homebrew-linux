cask "wordcraft-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.22.0"
  sha256 arm64_linux:  "dd4889b9b2feeea6515319d38c1a5137030a5fa758e5cd7c9fed003fed7353da",
         x86_64_linux: "44e619c10939af38dc94b10a5092f3d427899b1dafad6119a5b82aea800d6293"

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
