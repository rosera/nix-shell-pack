# Non-interactive Nix service environments

This catalog complements the interactive `development/` and `applications/`
shells. It does not replace or modify them. A service environment is a
normal `shell.nix` that provides tools without launching an interactive
session, printing banners, installing dependencies imperatively, or starting
background tasks.

## Catalog

| Service | Package (Nixpkgs attribute) | Purpose |
|---|---|---|
| [nix-go](nix-go/README.md) | go | Format and compile Go |
| [nix-pandoc](nix-pandoc/README.md) | pandoc | Document conversion |
| [nix-imagemagick](nix-imagemagick/README.md) | imagemagick | Image conversion |
| [nix-jq](nix-jq/README.md) | jq | JSON transformations |
| [nix-graphviz](nix-graphviz/README.md) | graphviz | Render DOT graphs |
| [nix-python](nix-python/README.md) | python313 | Python runtime |
| [nix-nodejs](nix-nodejs/README.md) | nodejs | JavaScript runtime |
| [nix-ruby](nix-ruby/README.md) | ruby | Ruby runtime |
| [nix-hugo](nix-hugo/README.md) | hugo | Static site build |

The language packages generally follow the source checkout. Node.js and Ruby
use the default package attributes from the pinned Nixpkgs snapshot rather
than legacy versioned attributes. Node.js 20 failed evaluation on the user's
snapshot; the Ruby change is preventive, not based on a reported failure.
Record and review resolved versions before deployment. Python 3.13 remains
unchanged because it passed the user's tests. jq and Graphviz are additions.
The JSON catalog is an inventory of paths, package attributes, provenance and
test files; it is **not** an executable adapter or authorization policy.

## Add these files to the existing repository

The ZIP is an additive overlay with `services/` at its root. From a clean
nix-shell-pack checkout:

```bash
unzip -n /path/to/nix-shell-pack-services.zip
git status --short
```

The `-n` option makes extraction non-overwriting. If a `services/` directory
already exists, review the incoming files before merging. Existing interactive
environments and their README files are unchanged. Source archive baseline:
GitHub ZIP metadata indicated commit
`2b75b783cb84cbf046ed087965bd01348d8001fd`.

## Requirements and pinning

- Bash, standard Unix file tools and a real working Nix installation with
  `nix-shell`, on Linux or macOS supported by the chosen Nixpkgs snapshot.
- A provisioned Nix store or permissions to obtain dependencies on a cold
  run. First-run provisioning can take time; Nix diagnostics belong on stderr.
- Use a reviewed Nixpkgs checkout; the expressions use the established
  `<nixpkgs>` lookup. Record its Git commit and content identity in deployment
  configuration. The archive does not bundle a Nixpkgs pin.
- Production consumers should separately pin the nix-shell-pack Git commit.
  Fetch and review the source at build/deployment time, not at request time.

For local development, NIX_PATH can point to your usual Nixpkgs. For a
repeatable test run, explicitly supply a local checkout:

```bash
export NIXPKGS_PATH=/absolute/path/to/approved/nixpkgs
export NIX_PATH="nixpkgs=$NIXPKGS_PATH"
nix-shell --version
git -C "$NIXPKGS_PATH" rev-parse HEAD
```

The test scripts pass `-I nixpkgs=$NIXPKGS_PATH` when provided. The manual
commands in each README use NIX_PATH; set it to the same snapshot.
A dirty checkout may differ from the recorded commit; use an immutable,
clean snapshot.

## Run the real tests

From the repository root:

```bash
# Start with the two foundational applications.
bash services/test.sh nix-go nix-pandoc

# Test any service independently.
bash services/nix-jq/test.sh

# Complete catalog (fails immediately on the first failure).
bash services/test.sh
```

Every service has a manual command, expected result and automated test
in its README. All tools actually execute through `nix-shell --pure
... --run`; no fake binaries, host-runtime fallback, or simulated
package manager are used. A missing nix-shell is an error (status 2), not
a skipped/pass result. A missing/incompatible package is also a failure.

The tests create temporary fixtures, separate stdout/stderr, validate
application output (including binary or filesystem artifacts), check an
application failure and ensure ordinary exit codes propagate. Nix's own
provisioning logs can appear on stderr, so tests require a stderr marker
rather than assume stderr is otherwise empty. Tests clean up their working
directories on normal exit. Version output is checked without pinning tool
patch releases, except where the source specifies a major/minor runtime.
No runtime test downloads application dependencies via npm/pip/gem/go modules.

## Service contract

1. Use a standard `shell.nix` and an operator-selected Nixpkgs snapshot.
2. Keep only necessary application packages, no terminal multiplexer, no
   welcome messages, no interactive prompt, no shellHook.
3. Commands receive stdin and return stdout as application data.
   Diagnostics must remain on stderr; application exit status is meaningful.
   Some tools produce files or directories rather than stream output.
4. Never install packages from an application startup hook.
5. Include a README with a usage example and expected result, and a real
   fixture-based test.sh.
6. No automatic service publishing. Runtime tools may be unsuitable for
   arbitrary public execution.

## Consumption by Piper / Go Runner

The repository is the source of truth for environments. A Go service can
configure an absolute path to a pinned checkout, resolve one approved
relative environment path from catalog.json, and invoke a trusted fixed
command in its isolated workspace using standard Nix.

Example of the relationship (operator-side, not a user-facing requirement):

```bash
nix-shell --pure -I "nixpkgs=$NIXPKGS_PATH" \
  /pinned/nix-shell-pack/services/nix-pandoc/shell.nix \
  --run 'pandoc -f markdown -t html'
```

The HTTP client shouldn't know about Nix or catalog.json. The caller can
continue using a simple curl request; selection of a known environment,
command, input and output belongs to the backend. Never interpolate
untrusted uploaded content into the shell command, nor allow untrusted
users to specify Nix expressions, source URLs or arbitrary commands.
Piper itself can remain a transport service. No Piper or Runner code,
API, deployment or authentication has been altered here.

**Security:** `nix-shell --pure` manages environment variables, not process
isolation. Before untrusted use, run each approved operation inside a
dedicated hardened sandbox with resource limits, controlled file access,
no host secrets, restricted networking and a reviewed command allowlist.
The trusted fixture execution in these tests is not evidence of sandbox
security. The runtime definitions are not approval to expose arbitrary Go,
Python, Node.js or Ruby code execution.

See [verification status](TEST-RESULTS.md) for the checks actually run.
