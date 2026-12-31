# Verification status

## User's genuine Nix execution (initial catalog)

The user reported the following results from their Nix environment:

| Service | Result |
|---|---|
| nix-go | PASS |
| nix-pandoc | PASS |
| nix-imagemagick | PASS |
| nix-jq | PASS |
| nix-graphviz | PASS |
| nix-python | PASS |
| nix-nodejs | FAIL during Nix evaluation: nodejs_20 removed |
| nix-ruby | Not reached (fail-fast launcher) |
| nix-hugo | Not reached (fail-fast launcher) |

The user separately ran the Pandoc stdin/stdout example and received the
expected HTML. The cold Nix cache fetch messages are normal provisioning
diagnostics; a console shows both output streams together.

## Compatibility update

- Use pkgs.nodejs instead of pkgs.nodejs_20. Validate version output without
  requiring a particular major number; keep real transformation/error tests.
- Use pkgs.ruby instead of pkgs.ruby_3_2 as a preventive change, not a
  diagnosis of a test failure. The actual Ruby operations remain tested.
- Keep all six passing service definitions unchanged.

Bash syntax and catalog/package consistency checks pass in the preparation
workspace. No Nix installation is available there, so neither updated
environment has been executed locally. The user should run
`bash services/test.sh nix-nodejs nix-ruby nix-hugo` followed by the entire
catalog. No mocked execution or insecure package overrides were used.
