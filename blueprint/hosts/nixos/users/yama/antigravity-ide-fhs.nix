{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    antigravity-ide-fhs
  ];
}
