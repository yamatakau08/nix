{ pkgs, inputs, ... }:

{
  imports = [
    inputs.self.homeModules.home-shared
    ./emacs-pgtk.nix
    ./imagemagick.nix
    ./google-drive-ocamlfuse.nix
    ./google-drive-ocamlfuse-service.nix
    ./android-studio.nix
    ./android-tools.nix

    ./fuzzel.nix
    ./waybar/waybar.nix
    ./brightnessctl.nix
    ./hypridle.nix
    ./hyprlock.nix
    ./hyprsaver.nix

    ./sqlite.nix # for Emacs my eced package
    ./dbeaver-bin.nix

    ./musescore.nix
    ./ffmpeg.nix

    ./ollama.nix
    ./aider-chat.nix

    ./mpv.nix
    ./jq.nix
    ./wl-screenrec.nix
    ./slurp.nix

    ./audacity.nix
    ./antigravity-ide-fhs.nix

    ./anki.nix
    ./scrcpy.nix
    ./android-file-transfer.nix

    ./pwvucontrol.nix
    ./gnumake.nix
  ];
}
