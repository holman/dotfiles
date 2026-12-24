# Dotfiles

Configuration for a macOS setup using Oh My Zsh (Agnoster), Volta, Vim/Neovim,
iTerm2, and VS Code. Based on [Holman's dotfiles](https://github.com/holman/dotfiles).

## How it works

`zsh/zshrc.symlink` becomes `~/.zshrc` when explicitly activated. It resolves this
repository's actual location as `$DOTFILES_ROOT`; `$ZSH` belongs to Oh My Zsh.
The repository can stay at `~/dotfiles` and does not require `~/.dotfiles`.

The shell loads `path.zsh` first from the `homebrew`, `editors`, `node`, and
`shell` topics, initializes the existing Oh My Zsh installation, then loads the
remaining topic files and any `completion.zsh` files. Repo commands in `bin/`
are added to PATH. The upstream prompt, Git aliases, Ruby, Yarn, and other
legacy topics are retained but are not loaded.

The shell preserves the Agnoster theme and current Oh My Zsh plugin list. It
adds Volta, direnv, and fzf integration when available, and uses Neovim locally
(if installed) or Vim over SSH. Oh My Zsh and its plugins must already be
installed and reviewed; these scripts never download them.

## Review and activate

Review the files before activation, especially any shell code:

```sh
cd ~/dotfiles
script/bootstrap --dry-run
# Only when ready to replace your active shell configuration:
script/bootstrap
```

Bootstrap only links `~/.zshrc` by default. Existing files are moved to
timestamped backups, never deleted. Re-running it skips an existing matching
link. It does not pull Git updates, install software, change your login shell,
or alter macOS preferences.

Your old `.zshrc` is backed up, not automatically merged or sourced. Move
reviewed machine-specific aliases, Java/keychain setup, work configuration,
and private environment settings into `~/.localrc` before activation. This
file is sourced last and stays outside the repository. Theme and plugin
overrides there require reinitializing Oh My Zsh, so edit their declarations
in `zsh/zshrc.symlink` instead.

## Git

Git migration is optional:

```sh
script/bootstrap --dry-run --git
script/bootstrap --git
```

Before linking `~/.gitconfig`, bootstrap copies the existing configuration to
`~/.gitconfig.local`, then backs up the original. The managed Git config only
includes that local file, preserving identity, authentication, Git LFS, and
other preferences. If a local config already exists while the main config is
not linked, bootstrap refuses to overwrite it. Merge your settings manually
and link `git/gitconfig.symlink` only after backing up the main config.
Global Git ignore files are left untouched.

Do not commit identities, credentials, or private Git configuration.

## Software and updates

`Brewfile` records explicitly installed Homebrew formulae and casks, not every
transitive dependency. Manually installed and company-managed apps are not
adopted by Homebrew.

```sh
bin/dot --check    # Check installed dependencies, ignoring newer available versions
bin/dot --install  # Explicit install with Homebrew's --no-upgrade option
bin/dot --update   # Explicit git pull --ff-only; no package updates
bin/dot --edit     # Open the repo in $EDITOR
```

Running `dot` without options only shows help. Homebrew must already be
installed using an approved process. Installers do not download and execute
remote setup scripts or force-link formulae.
Homebrew may still update dependencies required by an explicitly requested
installation; `--no-upgrade` avoids upgrading everything in the Brewfile.

## Editor and terminal

`editors/vscode-settings.json` captures portable settings from the current
VS Code setup. It is a merge reference, not automatically linked or copied.
Keep remote host details, extension credentials, and work-specific settings
local. Existing iTerm2 profiles remain unmanaged; a full preferences export
can include machine-specific or private information.

## Extending and restoring

Add shell configuration to one of the active topics, or explicitly update
the topic list in `zsh/zshrc.symlink`. New `.symlink` files are not linked
automatically; add only reviewed targets to `script/bootstrap`.

To restore a previous configuration, remove only the generated symlink and
move its timestamped backup back to the original path. Keep Git's local
configuration until you have confirmed the restored Git configuration works.
The `macos/` scripts are legacy opt-in utilities, never part of bootstrap or
package installation.
