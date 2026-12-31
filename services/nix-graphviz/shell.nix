# Non-interactive environment; no startup hook.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "graphviz-service";
  packages = [ pkgs.graphviz ];
}
