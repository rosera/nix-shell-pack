# Non-interactive environment; no startup hook.
# Based on applications/nix-pandoc/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "pandoc-service";
  packages = [ pkgs.pandoc ];
}
