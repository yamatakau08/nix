{ config, pkgs, ... }:

{
  programs.starship = {
    enable = true;
    configPath = "${config.xdg.configHome}/starship/starship.toml";
  };
}
