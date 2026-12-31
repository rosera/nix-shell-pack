# Non-interactive environment; no startup hook.
# Based on applications/nix-imagemagick/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "imagemagick-service";
  packages = [ pkgs.imagemagick ];
}
