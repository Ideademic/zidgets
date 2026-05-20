# Commands

Every command has a one- or two-letter alias.

```
zidgets                       # help
zidgets list      | l         # list installed widgets
zidgets install   | i <link>  # install a widget
zidgets remove    | r <name>  # remove a widget
zidgets source    | s         # re-source ~/.zidgetsrc in this shell
zidgets help      | h         # show help
zidgets docs      | d         # open the docs in your browser
zidgets init                  # one-time setup (writes ~/.zidgetsrc + wires zshrc)
```

---

## `list` / `l`

```sh
zidgets list
```

Prints each installed widget with its detected kind (`plugin` / `theme`), enabled state, and origin URL.

```
installed widgets (/Users/you/.zidgets/widgets)
  zsh-z                    plugin   enabled   https://github.com/agkozak/zsh-z
  zsh-autosuggestions      plugin   enabled   https://github.com/zsh-users/zsh-autosuggestions
  mytheme                  theme    enabled   https://raw.githubusercontent.com/you/.../mytheme.zsh-theme
```

---

## `install` / `i`

```sh
zidgets install <link>   [--name <override>] [--link|-L] [--git|--file|--local]
zidgets i       <link>
```

`<link>` is one of:

| Form | Example | Treated as |
| --- | --- | --- |
| GitHub shorthand | `agkozak/zsh-z` | `git clone https://github.com/agkozak/zsh-z` |
| Full git URL | `https://github.com/zsh-users/zsh-autosuggestions` | `git clone …` |
| `.git` URL | `git@github.com:foo/bar.git` | `git clone …` |
| Raw file URL | `https://raw.githubusercontent.com/.../my.zsh-theme` | `curl` into a fresh widget dir |
| Local file | `./my-prompt.zsh-theme` | copy into a fresh widget dir |
| Local directory | `~/dev/my-widget` | copy the dir into widgets/ |
| Local + `--link` | `~/dev/my-widget --link` | symlink instead of copy (great for iterating) |

### Name derivation

- For git: basename of the repo, minus `.git`.
- For files: basename, minus `.plugin.zsh` / `.zsh-theme` / `.zsh`.

Override with `--name`:

```sh
zidgets install https://github.com/zsh-users/zsh-autosuggestions --name autosuggest
```

### Mode override

Zidgets autodetects git vs file vs local. Force one with `--git`, `--file`, or `--local`:

```sh
zidgets install --file https://example.com/odd-url-without-extension
```

### `--link` for local widget authors

When you're actively iterating on a widget, copying it in every time is annoying. Use `--link`:

```sh
zidgets install --link ~/dev/my-widget
# now edits in ~/dev/my-widget are picked up by `zidgets source`
```

Removing a `--link` widget removes only the symlink — your source tree is left alone. Origin metadata (`.zidgets-origin`) is not written for linked directories, since that would land inside your source.

### Updating a widget

Re-install by removing and re-adding, or for git-based widgets:

```sh
git -C ~/.zidgets/widgets/zsh-z pull
zidgets source
```

---

## `remove` / `r`

```sh
zidgets remove <name>   [-y]
zidgets r <name>
```

Prompts for confirmation unless `-y`. Deletes `~/.zidgets/widgets/<name>` and re-sources `~/.zidgetsrc`.

> Aliases and functions defined by a removed widget remain in the current shell until restart. `exec zsh` for a clean reload.

---

## `source` / `s`

```sh
zidgets source
```

Re-sources `~/.zidgetsrc` in the current shell. Only works because `zidgets` is a shell function (defined in `.zidgetsrc`); a subprocess can't re-source the parent shell.

If `zidgets s` ever says *"must run as a shell function"*, your `.zshrc` isn't sourcing `~/.zidgetsrc` yet — run `zidgets init` and start a new shell.

---

## `help` / `h` / `docs` / `d`

`help` / `h` print local help. `docs` / `d` open this docs folder on GitHub in your browser (uses `open` on macOS, `xdg-open` on Linux, `wslview` on WSL).

---

## `init`

```sh
zidgets init                       # safe; won't overwrite ~/.zidgetsrc
zidgets init --force               # overwrite ~/.zidgetsrc
zidgets init --zshrc /path/to/rc   # add the source line to a non-default rc
```

One-time setup. See [Installation](Installation.md).
