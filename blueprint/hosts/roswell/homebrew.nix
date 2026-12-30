{ config, lib, pkgs, ... }:

{
  homebrew = {
    enable = true;

    onActivation = {
      cleanup = "zap";
      autoUpdate = true;
      upgrade = true;
    };

    taps = [
      # "houmain/tap" # for keymapper
      { name = "BarutSRB/tap"; trusted = true; } # for omniWM
    ];

    brews = [
      # "keymapper"
    ];

    casks = [
      "google-drive"
      "hammerspoon"
      "omniwm"
      # "karabiner-elements" # use Nixpkgs packages
      ## Claude Desktop is registered with auto_update: true
      ## Since upgrade is skipped, add greedy = true;
      { name = "claude"; greedy = true;} # Desktop

      "ollama-app"
      "antigravity-ide"
      "karabiner-elements"
    ];

    masApps = {
      ## Since LINE install failed, comment the following
      # "LINE" = 539883307;
      ## Since mas (Mac App Store command line interface) can't find DiXiM Play U, comment the following
      # "DiXiM Play U" = 1576816161;
    };
  };
}
