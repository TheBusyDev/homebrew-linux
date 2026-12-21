cask "gridcraft-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.20.0"
  sha256 arm64_linux:  "34afda8d11522185d13c54e2ca9d6d7d28d54be5c1e1894ab90fd928c36bcf53",
         x86_64_linux: "c990bb81168d50382ac5194b09cb93db4cd37a21ccd517c190f5557f57233165"

  url "https://github.com/storytold/gridcraft/releases/download/v#{version}/gridcraft-#{version}-linux-#{arch}.tar.gz"
  name "GridCraft"
  desc "Open-source, high-performance modern spreadsheet application, built in pure Rust"
  homepage "https://getartcraft.com/apps/gridcraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  rename "gridcraft-#{version}-linux-#{arch}", "gridcraft-tmp"

  binary "bin/gridcraft"
  binary "bin/gridcraft-cli"
  artifact "share/applications/ai.storyteller.gridcraft.desktop",
           target: "#{Dir.home}/.local/share/applications/ai.storyteller.gridcraft.desktop"
  artifact "share/icons/hicolor/512x512/apps/ai.storyteller.gridcraft.png",
           target: "#{Dir.home}/.local/share/icons/ai.storyteller.gridcraft.png"

  preflight_steps do
    move_contents "gridcraft-tmp", "."
    remove "gridcraft-tmp", recursive: true

    mkdir_p ".local/share/applications", base: :home
    mkdir_p ".local/share/icons", base: :home
  end

  zap trash: "#{Dir.home}/.config/gridcraft"
end
