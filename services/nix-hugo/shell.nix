# Non-interactive environment; no startup hook.
# Based on applications/nix-hugo/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "hugo-service";
  packages = [ pkgs.hugo ];
}
