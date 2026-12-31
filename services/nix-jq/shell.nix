# Non-interactive environment; no startup hook.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "jq-service";
  packages = [ pkgs.jq ];
}
