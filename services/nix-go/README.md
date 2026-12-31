# Go service

Formatting, single-file compilation. Based on the package selection in `development/nix-go/shell.nix`.

**Nix package:** `pkgs.go`  
**Environment:** `services/nix-go/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf 'package main\nfunc main(){}\n' |
  nix-shell --pure services/nix-go/shell.nix --run 'gofmt'
```

Expected: Formatted Go source on stdout. No startup banner.

## Automated verification

```bash
bash services/nix-go/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-go
```

Real gofmt stdin, exact formatted stdout, native single-file build and execution of a trusted test fixture; invalid syntax rejected. Go build is tested offline with an isolated module-free cache and CGO disabled. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

The package follows the source shell; tmux, zsh and layout hooks are excluded. Default Go toolchain/package resolution is offline (GOTOOLCHAIN=local, GOPROXY=off, GOSUMDB=off). The test target is the host, not a fixed OS/architecture; Runner must select an explicit deployment target if returning binaries.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
