# Creating Widgets

A widget is a directory under `~/.zidgets/widgets/` containing one zsh file Zidgets knows how to source. That's it.

> **The widgets directory is the manifest.** Anything in `~/.zidgets/widgets/<anything>/` that contains a `<name>.plugin.zsh` (or any of the [supported entry-file names](#source-order)) is loaded on shell start. There's no `plugins=(…)` array, no JSON registry, no hidden state. The CLI's `install`/`remove` commands are sugar — you can ignore them and `mkdir`/`mv`/`rm` directly if you prefer.

Because Zidgets uses OhMyZsh's plugin layout, anything you write here will also work under OMZ unmodified.

## Three ways to add a widget

```sh
# 1. The fully manual way — just put files in the folder.
mkdir -p ~/.zidgets/widgets/my-widget
$EDITOR ~/.zidgets/widgets/my-widget/my-widget.plugin.zsh
zidgets source

# 2. From a local file or directory (copy).
zidgets install ./my-widget.plugin.zsh
zidgets install ~/dev/my-widget

# 3. From a local file or directory (symlink — edits go live).
zidgets install --link ~/dev/my-widget
```

For iterating on a widget you're authoring, option 3 is what you want.

## Layout

```
my-widget/
├── my-widget.plugin.zsh      # plugin (aliases, functions, anything)
└── _my-widget                # optional: zsh completion file
```

Or a theme:

```
my-prompt/
└── my-prompt.zsh-theme       # sets PROMPT / PS1
```

Or a single-file drop:

```
some-thing/
└── some-thing.plugin.zsh
```

## Source order

When `~/.zidgetsrc` loads a widget, it picks the **first** of these that exists:

1. `<name>.plugin.zsh`
2. `<name>.zsh-theme`
3. `init.zsh`
4. `plugin.zsh`
5. `<name>.zsh`

The widget's directory is also prepended to `fpath`, so any `_name` completion files and any zsh autoload functions in that directory get picked up by `compinit`.

## A minimal alias widget

`hello-aliases/hello-aliases.plugin.zsh`:

```zsh
alias hi='print -- "hello from a zidget"'
alias ll='ls -lah'
```

Install:

```sh
zidgets install ./hello-aliases       # local path also works as a git url
# or:
zidgets install your-user/hello-aliases
```

## A prompt widget (raw-file friendly)

The original use case for this whole tool — a one-file prompt you can iterate on and install with one URL.

`myprompt.zsh-theme`:

```zsh
PROMPT='%F{cyan}%~%f %F{green}❯%f '
RPROMPT='%F{8}%*%f'
```

Host it anywhere with a raw URL (GitHub Gist, your own repo, anywhere) and:

```sh
zidgets install https://raw.githubusercontent.com/you/widgets/main/myprompt.zsh-theme
```

Zidgets installs it as `~/.zidgets/widgets/myprompt/myprompt.zsh-theme` — sourceable because of rule 2 above. Override the name with `--name`.

## Finding your widget's own directory

Use the standard zsh idiom — works under Zidgets and OMZ:

```zsh
local widget_dir="${0:A:h}"
source "${widget_dir}/_helpers.zsh"
```

## OMZ environment available to your widget

Zidgets sets these before sourcing widgets, matching OMZ's contract:

| Var | Value |
| --- | --- |
| `$ZSH` | `~/.zidgets` |
| `$ZSH_CUSTOM` | `~/.zidgets/custom` |
| `$ZSH/plugins/<name>/` | resolves to `~/.zidgets/widgets/<name>/` (symlink) |
| `$ZSH/themes/<name>/`  | same |

So `$ZSH/plugins/<name>/asset.png` and `$ZSH/themes/<name>/<name>.zsh-theme` both resolve correctly for widgets that reference those paths.

## Distributing

- **Whole repo:** `git push` it. Users install with `zidgets i you/repo`.
- **Single file:** host a raw URL. Users install with `zidgets i <raw-url>`.

That's the whole authoring model. Same files work under OMZ, no Zidgets-specific build step.
