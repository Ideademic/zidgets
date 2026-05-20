# OhMyZsh Compatibility

Zidgets aims for **1:1 compatibility with OMZ plugins that do plugin-shaped things** — define aliases, functions, completion files, prompts. The mechanism is identical: same filename conventions, same `$ZSH`/`$ZSH_CUSTOM`/`fpath` setup, same source-on-shell-start lifecycle.

## What just works

Anything that:

- Lives in a `<name>.plugin.zsh` or `<name>.zsh-theme` file.
- Defines aliases, functions, completions, hooks, or sets `PROMPT` / `RPROMPT`.
- Reads `${0:A:h}` (or `$0:h`) to find its own directory.
- Reads `$ZSH/plugins/<name>/...` or `$ZSH/themes/<name>/...` to find sibling assets — the symlinks Zidgets sets up handle this.

This covers the vast majority of OMZ plugins in the wild. Examples that work as-is:

- [`zsh-z`](https://github.com/agkozak/zsh-z) / OMZ `z`
- [`zsh-autosuggestions`](https://github.com/zsh-users/zsh-autosuggestions)
- [`zsh-syntax-highlighting`](https://github.com/zsh-users/zsh-syntax-highlighting)
- [`fzf-tab`](https://github.com/Aloxaf/fzf-tab)
- Most prompt themes that are plain `*.zsh-theme` files (agnoster, robbyrussell, etc.) — though for prompts you may prefer a dedicated framework or one of the many standalone prompts.

## What partially works

Plugins that:

- Call OMZ-internal helper functions like `omz_urlencode`, `omz_diagnostic_dump`, `upgrade_oh_my_zsh`. These aren't stubbed — calls will error. In practice almost no third-party plugin uses them.
- `source $ZSH/lib/foo.zsh` — OMZ's `lib/` directory ships colored output helpers, history config, completion config, etc. Zidgets doesn't ship those (that's part of the "doesn't bloat your shell" promise). If a plugin needs them, it has to inline what it uses.

## What doesn't work

- The OMZ updater (`omz update`, `omz reload`). Use `brew upgrade zidgets` and `git pull` inside individual widget dirs.
- OMZ's `plugins=(…)` array in `.zshrc`. Zidgets doesn't read it. **Every widget installed in `~/.zidgets/widgets/` is loaded** — that's the model. If you want to skip one without uninstalling, drop a `.zidgets-disabled` file inside its directory:

  ```sh
  touch ~/.zidgets/widgets/zsh-z/.zidgets-disabled
  zidgets source
  ```

## Why no `plugins=(…)` array?

Because the directory **is** the manifest. If a widget is installed, it's loaded. If you don't want it loaded, remove it or disable it. This keeps the `.zshrc` truly empty of Zidgets concerns — which is the whole point.

## Reporting incompatibilities

If you find an OMZ plugin that doesn't work, open an issue with:

- the plugin URL,
- the error message,
- the line in the plugin source that fails.

If the fix is a small shim (e.g. defining a missing `omz_*` helper) we'll consider adding it. If the plugin depends on a substantial chunk of OMZ infrastructure, the answer is probably *"that plugin needs OMZ, not Zidgets."*
