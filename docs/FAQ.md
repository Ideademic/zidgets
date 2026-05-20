# FAQ

### Will Zidgets change my prompt?

No. Zidgets itself sets nothing on `PROMPT` / `PS1` / `RPROMPT`. If you want a custom prompt, install a prompt widget — that's the only way Zidgets touches your prompt, and it's opt-in by you.

### Will Zidgets define aliases I didn't ask for?

No. Zidgets's runtime defines exactly one shell function: `zidgets`. No aliases.

### Why not just write `source ~/.zsh/plugins/*` in my zshrc?

You can. Zidgets is what you get when you keep doing that for a year and the install/remove/source/list/docs commands stop being worth managing by hand.

### Why call them "widgets" instead of "plugins"?

Because the term *plugin* is already loaded with OMZ-specific connotations (the `plugins=(…)` array, the OMZ plugin directory, etc.) and the goal here is to feel different on purpose. Internally Zidgets uses the same filename conventions as OMZ — the rename is for users, not for the file format.

### Does Zidgets call `compinit`?

Yes — once, after loading widgets, with `-C` (fast path, no security check). Disable with `export ZIDGETS_SKIP_COMPINIT=1` before `source ~/.zidgetsrc` if you want to call `compinit` yourself.

### Can I run Zidgets and OhMyZsh side by side?

You can, but they'll both try to set `$ZSH` and the second one wins. Pick one. The point of Zidgets is to *replace* OMZ for users who want less; running both defeats the purpose.

### How do I update an installed widget?

For git-based widgets:

```sh
git -C ~/.zidgets/widgets/<name> pull
zidgets source
```

For file-based widgets:

```sh
zidgets remove <name>
zidgets install <url>
```

A future version may add `zidgets update`. For now, keep it explicit.

### Why no auto-update?

Because surprise behavior changes during shell startup is the exact thing that drives people away from heavyweight frameworks. If you want updates, run them.

### What zsh versions are supported?

Zidgets is tested on the zsh that ships with current macOS (5.9+) and the zsh in current Linux distros (5.8+). It uses standard zsh features (parameter expansion modifiers, `setopt local_options`, glob qualifiers) — no exotic syntax.

### Can I use this on bash?

No. Zidgets is zsh-only by design. OMZ plugins are zsh too, so there'd be nothing to load.

### Is this affiliated with OhMyZsh?

No. Zidgets is an independent project. OhMyZsh is a great framework — Zidgets is just an alternative for users who want something smaller.
