# Node.js service

JavaScript runtime. Based on the application in `development/nix-nodejs/shell.nix`.

**Nix package:** `pkgs.nodejs`  
**Environment:** `services/nix-nodejs/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
nix-shell --pure services/nix-nodejs/shell.nix --run 'node -e "console.log(42)"'
```

Expected: 42 plus a newline.

## Automated verification

```bash
bash services/nix-nodejs/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-nodejs
```

Real Node.js from the approved snapshot, JavaScript file reading stdin and returning exact stdout, trusted file fixture and error exit. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

Uses the approved Nixpkgs snapshot's default nodejs attribute instead of nodejs_20, which your test reports has been removed. Pin the snapshot and record the resolved version; review its support status before deployment. No npm installation or arbitrary public code execution.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
