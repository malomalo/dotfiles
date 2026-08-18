# .files

.files for **macOS** and **Arch Linux** managed with [chezmoi](https://chezmoi.io).

## Bootstrap

**macOS**

```sh
# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install chezmoi
brew install chezmoi

# Apply dotfiles
chezmoi init --apply <this-repo>
```

**Arch Linux**

```sh
# Install chezmoi (and git)
sudo pacman -S --needed chezmoi git

# Apply dotfiles
chezmoi init --apply <this-repo>
```

`chezmoi init --apply` will prompt for a **hostname**, write all dotfiles into
`$HOME`, then run the provisioning scripts once (install packages, apply OS
settings, etc.) and finally offer to reboot.

**Apps to setup manually**

- [ ] Syncthing
  
- [ ] 1Password
  

## Maintance

### Compare and update a single dotfile

chezmoi keeps two copies: the **live file** in `$HOME` (e.g. `~/.zshrc`) and the
**managed source** in this repo. Use these to compare one file and decide which
way to sync.

**Compare** the live file against the source:

> ```sh
> chezmoi status ~/.zshrc   # blank = in sync; M = differs
> chezmoi diff ~/.zshrc     # exact diff
> ```
>
> `chezmoi diff` always shows the change in the **source → home** direction:
> i.e. what `chezmoi apply` would do to the live file. So if you edited
> `~/.zshrc` directly, the diff shows your edit being *reverted* back to the
> source — that's the signal to pull it into the repo (below).

**Update the source from the live file** (you edited `~/.zshrc` in place and
want to keep it):

> ```sh
> chezmoi re-add ~/.zshrc   # copy the live file back into the source
> ```
>
> Then commit + push (see "Push up the local changes"). `re-add` only updates
> files chezmoi already manages; use `chezmoi add` for a brand-new file.

**Update the live file from the source** (the repo is authoritative and you
want `$HOME` to match):

> ```sh
> chezmoi apply ~/.zshrc
> ```

**Both changed** — reconcile with a 3-way merge:

> ```sh
> chezmoi merge ~/.zshrc
> ```

**Edit the source and apply in one step** (skip editing the live file):

> ```sh
> chezmoi edit --apply ~/.zshrc
> ```

**Pull and apply** the latest committed dotfiles:

> ```sh
> chezmoi update --verbose
> ```

**Preview** before applying:

> ```sh
> chezmoi git pull -- --autostash --rebase
> chezmoi diff
> chezmoi apply --verbose
> ```

**Add** a dotfile:

> ```sh
> chezmoi add ~/.foo
> ```

**Re-import** every drifted managed file at once:

> ```sh
> chezmoi re-add
> ```

**Push** up the local changes:

> ```sh
> chezmoi cd
> git status --short
> git add -A
> git commit -m "Update dotfiles"
> git push
> ```

**Add a macOS app:**

> Drop a `name.sh` in `.macos_src/applications/` that installs and configures
> the application. It's sourced automatically. Prefix a number if ordering
> matters.

**Add a macOS default configuration:**

> Drop a `name.sh` in `.macos_src/system-services/` or
> `user-services/`. Start it with `showinfo "Name:" "note"` and end with
> `showinfo "" "confirm"`.

**Add a CLI package / service:**

> Edit `run_once_04-cli-tools` or `run_once_05-services` and use `pkg_install`
> / `svc_start` to install the package and or service.

## Repo Layout

### Dotfiles

Managed files use chezmoi's [attribute prefixes](https://chezmoi.io/reference/source-state-attributes/):
`dot_` → `.`, `private_` → `0600`, `executable_` → `+x`. Examples:

| Source | Target |
| --- | --- |
| `private_dot_zshrc` | `~/.zshrc` (0600) |
| `private_dot_shell_aliases` | `~/.shell_aliases` (shared by bash + zsh) |
| `private_dot_ssh/private_config` | `~/.ssh/config` (dir 0700, file 0600) |
| `dot_config/zed/private_settings.json` | `~/.config/zed/settings.json` |
| `dot_config/ghostty/config` | `~/.config/ghostty/config` |

### Provisioning scripts

`run_` scripts are executed by chezmoi, not copied into `$HOME`. Naming encodes
behavior:

- `run_once_` — runs once ever (keyed by the rendered script's content hash).
- `run_onchange_` — re-runs whenever its content changes.
- `run_once_after_` — runs in the *after* phase, once all files are written.
- `NN-` — numeric ordering.
- `macos-` — macOS-only (gated on `{{ .chezmoi.os }}`); no OS label = cross-OS.

### Source-only support directories

Directories beginning with `.` are ignored by chezmoi as targets and used only
as includes / runtime sources:

- **`.helpers.sh`** — shared shell functions (`showinfo`, `ifMacBook`). Sourced
  by the provisioning scripts.
- **`.macos_src/`** — modular macOS provisioning, sourced at runtime via
  `$CHEZMOI_SOURCE_DIR`:
  - `system-services/*.sh` → sourced by `run_once_02`
  - `user-services/*.sh` → sourced by `run_once_03`
  - `applications/*.sh` → sourced by `run_once_06`

Because these are **sourced at runtime** (not inlined), editing or adding a file
in them does **not** change the aggregator's `run_once` hash — so it won't
re-run on already-provisioned machines. A fresh machine picks up everything.

### Cross-OS package dispatch

`.provision.sh` is a source-only helper (like `.helpers.sh`, not deployed to
`$HOME`). It defines `pkg_install` and `svc_start`, which route to `brew` on
macOS and `pacman`/`systemctl` on Arch (with a small package-name map, e.g.
`watch` → `procps-ng`). The install scripts (`run_once_04`, `run_once_05`)
source it at runtime via `$CHEZMOI_SOURCE_DIR`.

## Secrets

No plaintext secrets live in this repo. Machine-local secrets go in
`~/.config/shell/secrets` (git-ignored via `.chezmoiignore`), which `.shell_aliases`
sources if present. It defines, e.g., `EZ_USER` / `EZ_PASSWORD`. Recreate it by
hand on each machine.