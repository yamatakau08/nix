{ pkgs, lib, osConfig, ... }:
{

  # only available on linux, disabled on macos
  services.ssh-agent.enable = pkgs.stdenv.hostPlatform.isLinux;

  home.packages =
    [ pkgs.ripgrep ]
    ++ (
      # you can access the host configuration using osConfig.
      pkgs.lib.optionals (osConfig.programs.vim.enable && pkgs.stdenv.hostPlatform.isDarwin) [ pkgs.skhd ]
    );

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
  ]
  ++ lib.optionals osConfig.nixpkgs.hostPlatform.isLinux [
    ./anki.nix
    ./scrcpy.nix
    ./android-file-transfer.nix
  ]
  ++ lib.optionals osConfig.nixpkgs.hostPlatform.isDarwin [
  ];

}
