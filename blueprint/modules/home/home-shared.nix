{ pkgs, lib, osConfig, ... }:
{
  # only available on linux, disabled on macos
  services.ssh-agent.enable = pkgs.stdenv.hostPlatform.isLinux;

  home.packages = [ 
    pkgs.ripgrep
  ];

  home.stateVersion = "25.05"; # initial home-manager state

  imports = [
    ./fish.nix
    ./gnupg.nix
    ./wezterm.nix
    ./obsidian.nix
    ./google-chrome.nix
    ./git.nix

    # ./md-to-pdf.nix # Since build failed, comment.
    ./tree.nix
    ./claude-code.nix
    ./yt-dlp.nix

    ./hunspell.nix # for Emacs ispell
    ./fzf.nix
    ./starship.nix
  ];

}
