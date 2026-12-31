# Hugo service

Static site builds. Based on the package selection in `applications/nix-hugo/shell.nix`.

**Nix package:** `pkgs.hugo`  
**Environment:** `services/nix-hugo/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
nix-shell --pure services/nix-hugo/shell.nix --run 'hugo version'
```

Expected: Hugo version output. For a full build, run the documented automated test.

## Automated verification

```bash
bash services/nix-hugo/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-hugo
```

Builds a minimal local Hugo site into a temporary destination and verifies generated index HTML and content; invalid flag fails. No remote modules or themes. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

Retains Hugo, removes Zellij and terminal layout startup. Hugo is a file-to-directory artifact operation, not a simple stdin/stdout filter.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
