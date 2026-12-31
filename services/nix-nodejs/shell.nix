# Non-interactive environment; no startup hook.
# Based on development/nix-nodejs/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "nodejs-service";
  packages = [ pkgs.nodejs ];
}
