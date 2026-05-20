# Zidgets

> A minimal OhMyZsh alternative. One source line in your zshrc, and that's it.

Zidgets gives you OhMyZsh's plugin-by-URL model without OMZ's framework footprint. It doesn't change your prompt. It doesn't inject aliases. It adds **two lines** to your `.zshrc` — a comment and a `source ~/.zidgetsrc`. Everything else lives in `~/.zidgetsrc` and `~/.zidgets/`.

Plugins are called **widgets** and most OhMyZsh plugins work as-is.

```zsh
# ~/.zshrc — the entire footprint
# Zidgets - minimal OMZ alternative. See https://github.com/Ideademic/Zidgets
source ~/.zidgetsrc
```

## Install

```sh
brew install ideademic/tap/zidgets
zidgets init
exec zsh
```

## Use

```sh
zidgets install agkozak/zsh-z                    # github shorthand
zidgets install https://github.com/zsh-users/zsh-autosuggestions
zidgets install https://raw.githubusercontent.com/you/widgets/main/mytheme.zsh-theme
zidgets install ./my-prompt.zsh-theme            # a local file
zidgets install ~/dev/my-widget --link           # symlink (live edits for authors)

zidgets list
zidgets remove zsh-z
zidgets source                                    # re-source ~/.zidgetsrc
zidgets wiki                                      # open the wiki
```

Or skip the CLI entirely — the folder **is** the manifest:

```sh
mkdir -p ~/.zidgets/widgets/myhack
$EDITOR ~/.zidgets/widgets/myhack/myhack.plugin.zsh
zidgets source
```

Every command has a short alias:

```
l  list      i  install    r  remove
s  source    h  help       w  wiki
```

## How it stays small

- `~/.zidgetsrc` is ~80 lines of zsh: env vars, a glob over `~/.zidgets/widgets/*`, source the first OMZ-conventional file it finds in each (`<name>.plugin.zsh` → `<name>.zsh-theme` → `init.zsh` → `plugin.zsh` → `<name>.zsh`), call `compinit -C` once, define the `zidgets` shell function.
- The CLI is a single zsh script. It clones git URLs (or curls raw files) into `~/.zidgets/widgets/<name>/`. That's the whole install model.
- No `plugins=(…)` array. The widgets directory **is** the manifest — installed means loaded.

## OMZ compatibility

Zidgets sets `$ZSH`, `$ZSH_CUSTOM`, `fpath`, and symlinks `$ZSH/plugins → widgets` and `$ZSH/themes → widgets` so OMZ plugins that reference those paths work unchanged. See [OMZ Compatibility](https://github.com/Ideademic/Zidgets/wiki/OMZ-Compatibility) for the full story.

## Docs

Everything is on the [wiki](https://github.com/Ideademic/Zidgets/wiki):

- [Installation](https://github.com/Ideademic/Zidgets/wiki/Installation)
- [Commands](https://github.com/Ideademic/Zidgets/wiki/Commands)
- [Creating Widgets](https://github.com/Ideademic/Zidgets/wiki/Creating-Widgets)
- [OMZ Compatibility](https://github.com/Ideademic/Zidgets/wiki/OMZ-Compatibility)
- [FAQ](https://github.com/Ideademic/Zidgets/wiki/FAQ)

## License

Apache 2.0. See [LICENSE](LICENSE).
