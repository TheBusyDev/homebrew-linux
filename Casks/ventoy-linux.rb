cask "ventoy-linux" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "1.1.19"
  sha256 "7eaa775fc5ecaef75ee81b5f0e98c976560db8e1d4032190ea8d70144da1e4a9"

  url "https://github.com/ventoy/Ventoy/releases/download/v#{version}/ventoy-#{version}-linux.tar.gz"
  name "Ventoy"
  desc "Create bootable USB drives for ISO/WIM/IMG/VHD(x)/EFI files"
  homepage "https://www.ventoy.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :linux

  rename "ventoy-#{version}", "ventoy-tmp"

  %w[Ventoy2Disk.sh VentoyWeb.sh VentoyPlugson.sh VentoyGUI].each do |exec|
    command_wrapper exec.delete_suffix(".sh").downcase,
                    content: <<~SH
                      #!/bin/bash
                      cd "#{staged_path}" && exec ./#{exec} "$@"
                    SH
  end

  artifact "ventoygui.desktop",
           target: "#{Dir.home}/.local/share/applications/ventoygui.desktop"
  artifact "WebUI/static/img/VentoyLogo.png",
           target: "#{Dir.home}/.local/share/icons/ventoy.png"

  preflight_steps do
    move_contents "ventoy-tmp", "."
    remove "ventoy-tmp", recursive: true
    symlink "VentoyGUI.{{arch}}", "VentoyGUI" # Create a symbolic link for the correct architecture.

    mkdir_p ".local/share/applications", base: :home
    mkdir_p ".local/share/icons", base: :home

    write_file "ventoygui.desktop", <<~EOS
      [Desktop Entry]
      Name=Ventoy GUI
      Comment=Create bootable USB drives for ISO/WIM/IMG/VHD(x)/EFI files.
      Exec={{HOMEBREW_PREFIX}}/bin/ventoygui
      Icon=ventoy
      Keywords=usb;iso;bootable;
      StartupNotify=true
      Terminal=false
      Type=Application
      X-Categories=Utilities;
    EOS
  end

  caveats do
    <<~EOS
      You can run the Ventoy GUI by calling:
      >>> ventoygui # sudo privileges may be required.
      Other scripts are exposed to user's PATH, you can discover them by running:
      >>> compgen -c | grep "ventoy"
    EOS
  end
end
