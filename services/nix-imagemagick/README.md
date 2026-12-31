# ImageMagick service

Image processing. Based on the package selection in `applications/nix-imagemagick/shell.nix`.

**Nix package:** `pkgs.imagemagick`  
**Environment:** `services/nix-imagemagick/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf 'P3\n2 1\n255\n255 0 0 0 0 255\n' |
  nix-shell --pure services/nix-imagemagick/shell.nix --run 'magick ppm:- -resize 1x1! png:-' > result.png
```

Expected: A binary PNG file, 1 by 1 pixel.

## Automated verification

```bash
bash services/nix-imagemagick/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-imagemagick
```

PPM stdin through ImageMagick, PNG signature, actual PNG identification/dimensions, invalid PNG rejected. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

Uses ImageMagick 7's magick command; validate the selected Nixpkgs snapshot. Resource/decompression limits, format and delegate policies belong to a future isolated service.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
