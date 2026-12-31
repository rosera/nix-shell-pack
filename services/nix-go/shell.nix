# Non-interactive environment; no startup hook.
# Based on development/nix-go/shell.nix.
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "go-service";
  packages = [ pkgs.go ];
  CGO_ENABLED = "0";
  GOTOOLCHAIN = "local";
  GOPROXY = "off";
  GOSUMDB = "off";
}
