# homebrew-tap

Homebrew formulas for [factotum](https://github.com/antch57/factotum), a launcher that starts a lead agent and its sub-agent groups for each client.

## install

Stable, from the latest release:

```sh
brew install antch57/tap/factotum
```

Beta, from the latest beta prerelease:

```sh
brew install antch57/tap/factotum-beta
```

Both install the `factotum` and `fct` commands, and either one works as the command on your `PATH`. The tap also carries two short names for `brew install`: `brew install antch57/tap/fct` installs the stable formula, and `brew install antch57/tap/fct-beta` installs the beta formula.

## switch between stable and beta

The two formulas conflict, because both install `factotum` and `fct`. Homebrew will not link both at once. To switch, unlink one and link the other. Both stay installed:

```sh
brew unlink factotum && brew link factotum-beta     # stable -> beta
brew unlink factotum-beta && brew link factotum     # beta -> stable
```

If you would rather remove one, uninstall it and install the other:

```sh
brew uninstall factotum && brew install antch57/tap/factotum-beta
```

### factotum use

`factotum use` does the switching for you. With no argument it lists the installed factotum formulas, and `*` marks the one that is linked:

```sh
factotum use                 # list installed versions; * marks the linked one
factotum use stable          # link factotum (installs it if missing)
factotum use beta            # link factotum-beta (installs it if missing)
factotum use 0.2.0-beta.9    # link that version (installs it if missing)
```

`factotum use` needs factotum 0.2.0-beta.9 or later. The stable formula (0.1.0) does not have it yet, so use the `brew unlink` and `brew link` commands above until stable catches up.

## specific versions

Every release also has its own formula, `factotum@<version>`, for example `factotum@0.2.0-beta.9`. Install one to pin an older release:

```sh
brew install antch57/tap/factotum@0.2.0-beta.9
```

These formulas are keg-only. Homebrew installs them but does not link them onto your `PATH`, so they never conflict with `factotum` or `factotum-beta`. Run one by its full path, or link it on purpose. Homebrew refuses to link a keg-only formula without `--force`, so free the names first and then force the link:

```sh
brew unlink factotum                             # free the names first
brew link --force factotum@0.2.0-beta.9          # put factotum and fct on your PATH
```

Switch back with `brew unlink factotum@0.2.0-beta.9 && brew link factotum`, or run `factotum use stable`. Every version reads and writes the same `~/.factotum` folder, so your clients, notes and settings are shared. An older version may not understand state that a newer one wrote.

There is no `factotum@beta` formula, and Homebrew cannot load one. The beta channel is always `factotum-beta`.

## prerequisites

- macOS. The formulas declare `depends_on :macos`.
- [Claude Code](https://claude.com/claude-code) 2.1.295 or later. Factotum starts it.
- `gh`, `git` and `python`. Homebrew installs these as dependencies.
- The `openspec` CLI, only for the design group. Install it yourself on Node 22.20 or later: `npm install -g @fission-ai/openspec@latest`. Factotum never runs `npm` itself.

## first run

Run the setup check once after installing:

```sh
factotum setup
```

It checks the two plugins factotum relies on (superpowers and sharp-edges) and the `openspec` CLI. If something is missing, it prints the exact `claude plugin` commands and asks before running them. It needs a terminal to ask.

## upgrade and uninstall

```sh
brew upgrade antch57/tap/factotum      # or antch57/tap/factotum-beta
brew uninstall factotum                # or factotum-beta
brew uninstall factotum@0.2.0-beta.9   # a specific version, if you installed one
```

Nothing updates itself. After an upgrade, relaunch your Claude Code sessions.

Uninstalling does not remove `~/.factotum/`, your client folders or your workspaces. Delete those yourself when you are sure, because they hold your notes and settings.

## how releases reach this tap

- Releases are cut by semantic-release from conventional commits in the factotum repository. Stable releases come from `main`. Beta prereleases (`X.Y.Z-beta.N`) come from `beta`.
- After each release, the factotum release workflow downloads the tarball, computes its SHA-256 and opens a pull request in this repository against `main`. The pull request is titled `factotum <version>`.
- A beta release updates only `factotum-beta.rb`. A stable release updates `factotum.rb`, and also `factotum-beta.rb` when the stable version is newer than the beta formula, so the beta formula is never behind stable and a hotfix cannot roll it back.
- The workflow rewrites only `url`, `homepage` and `sha256`. Any other change to a formula has to be made by hand in both formulas.
- The tap job then merges that pull request itself, once its checks pass. If a check fails, the job fails and the pull request stays open for a person to look at.
- Each release also adds `Formula/factotum@<version>.rb` once. That file is never rewritten.

To check a release by hand, download the archive from the `url` line of the formula and compare its checksum with the `sha256` line:

```sh
curl -L -o factotum.tar.gz "<url from the formula>"
shasum -a 256 factotum.tar.gz
```

Homebrew also verifies the checksum when it installs the formula.

## issues

Report problems with factotum at https://github.com/antch57/factotum.
