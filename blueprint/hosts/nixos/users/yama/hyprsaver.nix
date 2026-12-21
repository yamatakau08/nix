{ config, pkgs, inputs, ... }:

{
  home.packages = [
    inputs.hyprsaver.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
