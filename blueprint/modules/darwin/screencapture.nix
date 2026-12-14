{ config, ... }:

let
  inherit (config.users.users.${config.system.primaryUser}) home;
in
{
  # https://github.com/nix-darwin/nix-darwin/blob/0f13334274c6c670d300fbe7d1fef7d806e43465/modules/system/defaults/screencapture.nix
  system.defaults.screencapture = {
    location = "${toString home}/screencapture";
  };
}
