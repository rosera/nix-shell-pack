# jq service

JSON transformations. New service environment, not a duplicate of an existing interactive shell.

**Nix package:** `pkgs.jq`  
**Environment:** `services/nix-jq/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf '{"z":1,"a":2}\n' |
  nix-shell --pure services/nix-jq/shell.nix --run 'jq -cS .'
```

Expected: Exactly {"a":2,"z":1} plus a newline.

## Automated verification

```bash
bash services/nix-jq/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-jq
```

Valid JSON through stdin, exact sorted compact stdout, malformed JSON fails. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

New service-only environment; no original jq shell was found. Do not expose arbitrary jq filters as unrestricted parameters without review and limits.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
