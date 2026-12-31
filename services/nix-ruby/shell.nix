# Non-interactive environment; no startup hook.
# Based on development/nix-ruby/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "ruby-service";
  packages = [ pkgs.ruby ];
}
