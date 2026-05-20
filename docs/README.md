# Zidgets

A minimal OhMyZsh alternative. **One** source line in your `.zshrc` and a one-line explaining comment — that's the only footprint Zidgets adds. No prompt changes, no aliases injected, no surprises. Everything else lives in `~/.zidgetsrc` and `~/.zidgets/`.

Plugins are called **widgets** and most OhMyZsh plugins work as-is.

```zsh
# ~/.zshrc
# Zidgets - minimal OMZ alternative. See https://github.com/Ideademic/Zidgets
source ~/.zidgetsrc
```

## Why?

OhMyZsh is great but it edits your prompt, drops a giant `ZSH_THEME=` block into your zshrc, ships its own opinionated aliases, and assumes you want a framework. If all you want is *"install zsh plugins by URL and source them on shell start"*, Zidgets is that — in about 100 lines of zsh.

## In 30 seconds

```sh
# install via brew (from your tap)
brew install ideademic/tap/zidgets
zidgets init                           # writes ~/.zidgetsrc, adds source line
exec zsh                                # restart your shell

# install widgets by github shorthand…
zidgets install agkozak/zsh-z

# …or full git URL…
zidgets install https://github.com/zsh-users/zsh-autosuggestions

# …or a single raw file (great for prompts/themes)
zidgets install https://raw.githubusercontent.com/you/widgets/main/mytheme.zsh-theme

# …or a local file/dir you're writing
zidgets install ./my-prompt.zsh-theme
zidgets install --link ~/dev/my-widget   # symlink, so edits go live

zidgets list
zidgets remove zsh-z
```

Or skip the CLI — the folder **is** the manifest:

```sh
mkdir -p ~/.zidgets/widgets/myhack
$EDITOR ~/.zidgets/widgets/myhack/myhack.plugin.zsh
zidgets source
```

## Next steps

- **[Installation](Installation.md)** — getting brew set up, the `init` command, what gets written where
- **[Commands](Commands.md)** — the full command surface
- **[Creating Widgets](Creating-Widgets.md)** — write your own widget (alias pack, prompt, completion helper, whatever)
- **[OMZ Compatibility](OMZ-Compatibility.md)** — what works, what doesn't, why
- **[FAQ](FAQ.md)** — the questions that come up
