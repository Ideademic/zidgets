# Changelog

## 0.1.0 — initial release

- `zidgets` CLI with `list`, `install`, `remove`, `source`, `help`, `wiki`, `init`
- One-letter aliases for every command (`l`, `i`, `r`, `s`, `h`, `w`)
- `~/.zidgetsrc` runtime: loads widgets in OMZ source-order, sets `$ZSH` / `$ZSH_CUSTOM`, symlinks `plugins`/`themes` for OMZ-path compatibility, runs `compinit -C` once
- Install via git URL, GitHub shorthand (`user/repo`), `.git` URL, raw file URL, **or a local file/directory path**
- `--link` / `-L` flag: symlink a local widget instead of copying (great for widget authors iterating live)
- The widgets directory is the manifest — manual `mkdir`/`mv`/`rm` in `~/.zidgets/widgets/` works without the CLI
- `--name` override for install
- Per-widget `.zidgets-disabled` opt-out
- Apache 2.0 license
- Homebrew formula
