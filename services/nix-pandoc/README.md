# Pandoc service

Document conversion. Based on the package selection in `applications/nix-pandoc/shell.nix`.

**Nix package:** `pkgs.pandoc`  
**Environment:** `services/nix-pandoc/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf '# Hello World\n' |
  nix-shell --pure services/nix-pandoc/shell.nix --run 'pandoc -f markdown -t html'
```

Expected: Exactly <h1 id="hello-world">Hello World</h1> plus a newline.

## Automated verification

```bash
bash services/nix-pandoc/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-pandoc
```

Markdown stdin to exact HTML stdout; Markdown file to DOCX artifact; DOCX round-trip via Pandoc; unsupported format fails with diagnostics. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

The previous welcome hook is removed. This supplies Pandoc only, not a PDF engine such as LaTeX or wkhtmltopdf. Remote HTML and document processing require isolation and safe output handling.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
