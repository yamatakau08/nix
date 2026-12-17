{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    xremap
  ];

  imports = [
    # Requires `xremap-flake` (`github:xremap/nix-flake`) to be defined in `flake.nix` `inputs`.
    inputs.xremap-flake.nixosModules.default
  ];

  services.xremap = {
    enable = true;
    withNiri = true;
    # Hardcoded because `username` is not passed via module args in this host config.
    # Must match the target login user since `serviceMode = "user"` runs as a user service.
    userName = "yama";
    serviceMode = "user";
    watch = true;

    yamlConfig = builtins.readFile ./xremap-config.yml;
  };

}
