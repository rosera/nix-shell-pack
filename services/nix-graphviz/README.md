# Graphviz service

Diagram rendering. New service environment, not a duplicate of an existing interactive shell.

**Nix package:** `pkgs.graphviz`  
**Environment:** `services/nix-graphviz/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf 'digraph { A -> B }\n' |
  nix-shell --pure services/nix-graphviz/shell.nix --run 'dot -Tpng' > diagram.png
```

Expected: A PNG image returned on stdout.

## Automated verification

```bash
bash services/nix-graphviz/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-graphviz
```

Graphviz version on stderr, DOT stdin to PNG with signature, SVG output, invalid DOT rejected. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

New service-only environment. SVG may contain active content; serve as an attachment or sanitize appropriately. Treat Graphviz input as untrusted when exposed remotely.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
