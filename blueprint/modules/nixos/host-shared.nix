{ pkgs, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # programs.vim.enable = true;

  # you can check if host is darwin by using pkgs.stdenv.hostPlatform.isDarwin
  environment.systemPackages = [
    pkgs.btop
  ]
  ++ (pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.vim ])
  ++ (pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [ pkgs.xbar ]);
}
