# Python service

Python runtime. Based on the package selection in `development/nix-python/shell.nix`.

**Nix package:** `pkgs.python313`  
**Environment:** `services/nix-python/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf 'hello\n' |
  nix-shell --pure services/nix-python/shell.nix --run 'python -c "import sys; sys.stdout.write(sys.stdin.read().upper())"'
```

Expected: HELLO plus a newline.

## Automated verification

```bash
bash services/nix-python/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-python
```

Real Python 3.13, stdin/stdout transform, trusted file fixture execution and nonzero exit with diagnostics. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

Keeps python313 from the existing shell. This is a runtime for trusted test fixtures, not a public arbitrary-code service. No pip packages are installed at startup.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
