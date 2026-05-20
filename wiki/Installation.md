# Installation

Zidgets is distributed exclusively via Homebrew / Linuxbrew.

## 1. Install the CLI

```sh
brew install ideademic/tap/zidgets
```

If you haven't tapped the repo yet:

```sh
brew tap ideademic/tap
brew install zidgets
```

## 2. Run `zidgets init`

```sh
zidgets init
```

This does **only** two things:

1. Writes `~/.zidgetsrc` (the runtime — sources widgets, defines the `zidgets` shell function, sets OMZ compatibility shims).
2. Appends two lines to your `~/.zshrc` if they're not already there:

   ```zsh
   # Zidgets - minimal OMZ alternative. See https://github.com/Ideademic/Zidgets
   source ~/.zidgetsrc
   ```

That's the entire imprint on your zshrc.

If `~/.zidgetsrc` already exists, `init` leaves it alone (use `--force` to overwrite). If your zshrc already has the source line, `init` doesn't add a duplicate.

## 3. Reload your shell

```sh
exec zsh
```

…or just `source ~/.zidgetsrc` in the current shell.

## What lives where

| Path | What |
| --- | --- |
| `~/.zidgetsrc` | The runtime. Sourced from your `.zshrc`. |
| `~/.zidgets/widgets/<name>/` | Each installed widget lives here. |
| `~/.zidgets/plugins → widgets` | Symlink so OMZ plugins finding `$ZSH/plugins/<name>/` work. |
| `~/.zidgets/themes → widgets`  | Same idea for OMZ themes. |
| `~/.zidgets/custom/` | OMZ-compat `$ZSH_CUSTOM` directory (created lazily). |
| `$XDG_CACHE_HOME/zidgets/` | compinit cache. |

## Uninstalling

```sh
brew uninstall zidgets
rm -rf ~/.zidgets ~/.zidgetsrc
# then remove the two lines from ~/.zshrc
```

Zidgets won't touch your zshrc on uninstall — you decide when to remove the source line.

## Updating

```sh
brew upgrade zidgets
```

To update widgets themselves, see [Commands → install](Commands#install-i).
