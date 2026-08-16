# WezTerm Strata

Amber Strata is a modern amber-CRT configuration for WezTerm. Its palette is
ported from the matching Konsole profile and uses Terminus TTF for the same
compact terminal character.

## What is here

- `wezterm.lua` — the complete WezTerm configuration
- exact Amber Strata foreground, background, and ANSI colors
- heavier LCD-rendered Terminus glyphs
- compact modern tabs and integrated window controls
- subtle cursor and visual-bell animation

## Controls

- `Ctrl+W` — close the current tab (with confirmation)
- `Ctrl+Shift+T` — open a new tab
- `Ctrl+Shift+P` — open WezTerm's command palette

WezTerm does not provide Konsole's traditional File/Edit/View menu bar. The
command palette is its searchable equivalent for actions and settings.

The phosphor bloom is applied separately by the Amber Strata KWin effect. It
belongs at the compositor layer because WezTerm does not expose a custom
post-processing shader hook.

## Try it without installing

From this repository, run:

```bash
wezterm --config-file ./wezterm.lua start
```

This is a safe preview and does not replace another terminal or configuration.

## Install

WezTerm normally reads `~/.config/wezterm/wezterm.lua`. Keep this repository as
the source of truth and link its configuration into that location:

```bash
mkdir -p ~/.config/wezterm
ln -s "$(pwd)/wezterm.lua" ~/.config/wezterm/wezterm.lua
```

After installation, saving `wezterm.lua` automatically reloads open WezTerm
windows. If a real config file already exists at the destination, back it up
before creating the link.

## Git workflow

After testing a change:

```bash
git status
git diff
git add wezterm.lua README.md
git commit -m "Add initial Amber Strata WezTerm theme"
git push
```

`git diff` is especially useful while learning: it shows exactly what will be
recorded before you stage and commit it.
