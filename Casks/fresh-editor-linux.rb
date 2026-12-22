cask "fresh-editor-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "0.5.13"
  sha256 arm64_linux:  "b0040b2cf54bf77d225bc0fa319fb6459ed6d0ffcc4d1bd87354d55223ac73b0",
         x86_64_linux: "2908aaf27ed8f388830f64d83b3172dc636018f6f2353f4e8bbd8ee0ce630975"

  url "https://github.com/sinelaw/fresh/releases/download/v#{version}/fresh-editor-#{arch}-unknown-linux-gnu.tar.xz"
  name "Fresh Editor"
  desc "Terminal based IDE & text editor: easy, powerful and fast"
  homepage "https://getfresh.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  rename "fresh-editor-#{arch}-unknown-linux-gnu", "fresh-editor-tmp"

  binary "fresh"
  artifact "fresh.desktop",
           target: "#{Dir.home}/.local/share/applications/fresh.desktop"
  artifact "icons/512x512/apps/fresh.png",
           target: "#{Dir.home}/.local/share/icons/fresh.png"

  preflight_steps do
    move_contents "fresh-editor-tmp", "."
    remove "fresh-editor-tmp", recursive: true

    mkdir_p ".local/share/applications", base: :home
    mkdir_p ".local/share/icons", base: :home
  end

  zap trash: [
    "#{Dir.home}/.config/fresh",
    "#{Dir.home}/.local/share/fresh",
  ]
end
