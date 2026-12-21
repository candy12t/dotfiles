# tokyonight

Home Manager module that applies [tokyonight](https://github.com/folke/tokyonight.nvim) colors to each tool from one place.

## Usage

Set the style once in `nix/home/theme.nix`:

```nix
{
  tokyonight = {
    enable = true;
    style = "moon";
  };
}
```

Every target follows the global settings. Override them per target when needed:

```nix
{
  tokyonight.tmux.style = "night";
  tokyonight.bat.enable = false;
}
```

## Options

### Global

| Option | Type | Default | Description |
|---|---|---|---|
| `tokyonight.enable` | bool | `false` | Enable every target |
| `tokyonight.style` | `"night"`, `"moon"`, `"storm"` or `"day"` | `"moon"` | Style used by every target |
| `tokyonight.package` | package | `package.nix` | Source of folke/tokyonight.nvim |
| `tokyonight.palette` | attrs of string, read-only | | Colors of `tokyonight.style` |

### Per target

| Option | Type | Default | Description |
|---|---|---|---|
| `tokyonight.<target>.enable` | bool | `tokyonight.enable` | Enable the target |
| `tokyonight.<target>.style` | same as `tokyonight.style` | `tokyonight.style` | Style used by the target |
| `tokyonight.<target>.palette` | attrs of string, read-only | | Colors of `tokyonight.<target>.style` |
| `tokyonight.iterm2.colorsFile` | path, read-only | | `.itermcolors` file of `tokyonight.iterm2.style` |

## Targets

A target applies only when its program is enabled. It never enables the program by itself.

| Target | Applied when | What it sets |
|---|---|---|
| `bat` | `programs.bat.enable` | `programs.bat.themes` and `programs.bat.config.theme` from `extras/sublime` |
| `delta` | `programs.delta.enable` | Prepends `extras/delta/*.gitconfig` to `programs.git.includes` |
| `eza` | `programs.eza.enable` | `programs.eza.theme` from `extras/eza` |
| `fzf` | `programs.fzf.enable` | `~/.config/fzf/tokyonight` built from `extras/fzf`, set as `FZF_DEFAULT_OPTS_FILE` |
| `iterm2` | `tokyonight.iterm2.enable` | Nothing. Exposes `tokyonight.iterm2.colorsFile` |
| `neovim` | `programs.neovim.enable` | `vim.g.tokyonight_style` through `programs.neovim.initLua` |
| `tmux` | `programs.tmux.enable` | Sources `extras/tmux` at the top of `programs.tmux.extraConfig` |

### delta

The include comes first in `programs.git.includes`, so later includes such as `~/.config/git/local.gitconfig` can override it.

### iterm2

Home Manager has no iTerm2 module, so this target sets nothing. `nix/home/iterm2.nix` reads `tokyonight.iterm2.colorsFile` and merges it into the Dynamic Profile while `tokyonight.iterm2.enable` is true.

### neovim

The Neovim config in `config/nvim/` is not managed by Nix, so only the style is passed. `config/nvim/lua/plugins/colorscheme.lua` reads it:

```lua
opts = {
  style = vim.g.tokyonight_style or "moon",
},
```

This target needs `programs.neovim.sideloadInitLua = true`. Without it, Home Manager writes `~/.config/nvim/init.lua`, which conflicts with the symlink to `config/nvim/`.

### tmux

The colorscheme is loaded with `lib.mkBefore`, so settings in `nix/home/tmux.nix` come after it. Plugins that read `status-right`, such as prefix-highlight, must be loaded there.

## Palette

The palette comes from `extras/helix/tokyonight_<style>.toml` and uses the color names of the Neovim plugin (`blue`, `bg_dark`, `fg`, and so on). Use it to color settings that no target covers:

```nix
{ config, ... }:
let
  palette = config.tokyonight.tmux.palette;
in
{
  programs.tmux.extraConfig = ''
    set -g @prefix_highlight_fg "${palette.bg_dark}"
    set -g @prefix_highlight_bg "${palette.blue}"
  '';
}
```

Use `tokyonight.<target>.palette` for settings of a target so they follow that target's style. Use `tokyonight.palette` for everything else.

## Version

`package.nix` fetches folke/tokyonight.nvim with git at the commit that `config/nvim/nvim-pack-lock.json` pins, so the colors always match the Neovim plugin. Git checks the fetched objects against the commit hash, so no separate content hash is needed.

To update, run `:packupdate` in Neovim and rebuild.

## Adding a target

Create `<target>.nix` in this directory:

```nix
{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.foo;
in
{
  options.tokyonight.foo = tokyonight.mkTargetOptions "foo";

  config = lib.mkIf (cfg.enable && config.programs.foo.enable) {
    programs.foo.themeFile = "${config.tokyonight.package}/extras/foo/tokyonight_${cfg.style}.conf";
  };
}
```

Then add it to `imports` in `default.nix`. The argument of `mkTargetOptions` must match the attribute name under `tokyonight`.

## Files

| File | Contents |
|---|---|
| `default.nix` | Global options and the list of targets |
| `lib.nix` | Style type, palette loader and `mkTargetOptions` |
| `package.nix` | Source of folke/tokyonight.nvim |
| `<target>.nix` | Options and settings of one target |
