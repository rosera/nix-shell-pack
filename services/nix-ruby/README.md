# Ruby service

Ruby runtime. Based on the application in `development/nix-ruby/shell.nix`.

**Nix package:** `pkgs.ruby`  
**Environment:** `services/nix-ruby/shell.nix`  
**Execution:** non-interactive; no shellHook or startup messages.

## Manual verification

From the nix-shell-pack repository root, with the approved Nixpkgs snapshot in NIX_PATH:

```bash
printf 'hello\n' |
  nix-shell --pure services/nix-ruby/shell.nix --run 'ruby -e "STDOUT.write(STDIN.read.upcase)"'
```

Expected: HELLO plus a newline.

## Automated verification

```bash
bash services/nix-ruby/test.sh
# Or run the same test through the catalog:
bash services/test.sh nix-ruby
```

Ruby from the approved snapshot, stdin transform and trusted file fixture; exception produces a failing exit. The shared contract also checks exact stdout, a separate stderr marker, and propagation of exit code 7. It uses a temporary directory and removes its fixtures on exit.

## Notes

Uses the approved Nixpkgs snapshot's default ruby attribute to avoid relying on a legacy versioned package. Pin the snapshot and record the resolved version; review its support status before deployment. Drops interactive editors, gemstash and the mixed-version RuboCop dependency; no gem install or network startup hooks. Additional gems should be declared in Nix if required.

This environment only provisions tools; it is not a security sandbox. No actual Nix execution was performed when preparing this contribution. Run the test in a real Nix environment before approving for Runner.
