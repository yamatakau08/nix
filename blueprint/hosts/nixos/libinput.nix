# Temporary overlay: libinput 1.33.0 crashes niri on palm touch
# (tp_tap_handle_state assertion); fixed in 1.33.1.
# Remove this module once nixos-unstable ships libinput 1.33.1.
{ ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      libinput = prev.libinput.overrideAttrs (old: {
        version = "1.33.1";
        src = prev.fetchFromGitLab {
          domain = "gitlab.freedesktop.org";
          owner = "libinput";
          repo = "libinput";
          tag = "1.33.1";
          hash = "sha256-LwAxnx+/nnWavsEXnmYxHkxHukm/wvupmS5enK2ShaA=";
        };
      });
    })
  ];
}
