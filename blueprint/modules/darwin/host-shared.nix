{ pkgs, ... }:
{
  # hosts/roswell/darwin-configuration.nix で nix.enable = false; (Determinate Nix 利用)を宣言しているので、
  # 下記の nix.settings.experimental-features は適用されない。
  # nix.enable = true; 時に有効化される。
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = [
    pkgs.btop
  ];

  imports = [
    ./screencapture.nix
  ];
}
