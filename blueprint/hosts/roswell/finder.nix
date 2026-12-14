{ pkgs, ... }:

{
  system.defaults.finder = {
    AppleShowAllExtensions = true; # https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.AppleShowAllExtensions
    AppleShowAllFiles = true;  # https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.AppleShowAllFiles
    ShowPathbar = true;        # https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowPathbar
  };
}
