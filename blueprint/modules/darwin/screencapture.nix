{ config, lib, ... }:

let
  user = config.system.primaryUser;
  location = "${config.users.users.${user}.home}/screencaptures";
in
{
  # https://github.com/nix-darwin/nix-darwin/blob/0f13334274c6c670d300fbe7d1fef7d806e43465/modules/system/defaults/screencapture.nix
  system.defaults.screencapture.location = location;

  system.activationScripts.postActivation.text = ''
    sudo -u ${lib.escapeShellArg user} mkdir -p ${lib.escapeShellArg location}
  '';
}
