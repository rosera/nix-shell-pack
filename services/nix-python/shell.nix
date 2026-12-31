# Non-interactive environment; no startup hook.
# Based on development/nix-python/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "python-service";
  packages = [ pkgs.python313 ];
}
