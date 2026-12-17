[![](https://img.shields.io/badge/emacs-config-brightgreen.svg)](https://github.com/tejasbubane/dotemacs)

# Tejas' Emacs Configuration

## Usage

This config targets Emacs 31.1 or later. Its built-in `use-package` installs
missing third-party packages on startup, so the first launch can take longer.

Clone this repo in `~/.emacs.d`:

```sh
cd ~/ && git clone git@github.com:tejasbubane/dotemacs.git .emacs.d
```

Open Emacs to install the configured packages.

## Dependencies

1. **Font** : The font I use is [Fira Code](https://github.com/tonsky/FiraCode).
   Make sure it is installed on your system.
   Otherwise emacs will throw an error on startup.
   If you prefer to use some other font, change it [here](config/theme-font-config.el).
   Ligatures are configured [here](utils/fira-code-mode.el). They use Cairo + [ligature.el](https://github.com/mickeynp/ligature.el)
   and hence require Emacs 27.1+. For older versions use one of the methods [here](https://github.com/tonsky/FiraCode/wiki/Emacs-instructions).
   Or just comment the entire thing out if you plan not to use Fira-code.

2. **rgrep**: `rg` is used for code searching. More about `rgrep` and installation instructions are
   [here](https://github.com/BurntSushi/ripgrep).
   Invoke it using `M-x rg` more info - [rg.el](https://github.com/Wilfred/ag.el).

3. **hunspell**: [hunspell](https://hunspell.github.io/) and its dictionaries are required
   for [flyspell-mode](https://www.emacswiki.org/emacs/FlySpell) to work. Install them with your package manager.
   For example in archlinux: `sudo pacman -S hunspell hunspell-en_us hunspell-en_gb`


## Update packages

Run `M-x package-upgrade-all` to refresh the package lists and confirm upgrades.
Emacs keeps previous versions on disk for rollback through `package-load-list`.

## Treesitter modes

[Emacs 29+ introduced tree-sitter](https://emacs-tree-sitter.github.io/) which is better at parsing programming languages.
There is a neat package [treesit-auto.el](https://github.com/renzmann/treesit-auto/) which automates everything related to treesitter modes.
It fetches language grammars, enables treesitter major modes for language whenever possible and falls back to normal modes when it cannot.

When you open a language file for the first time, you will be prompted to install the language grammar. It will be compiled and stored in `.emacs.d/tree-sitter` and will be used for all future buffers.

## Credits

My config has bits and pieces taken from these resources:

* The brilliant README `use-package` has got:
https://github.com/jwiegley/use-package/blob/master/README.md

* Mastering emacs' post on use-package:
https://www.masteringemacs.org/article/spotlight-use-package-a-declarative-configuration-tool

* Ruby and Rails:
http://crypt.codemancers.com/posts/2013-09-26-setting-up-emacs-as-development-environment-on-osx/

* General config (Theme, font, window-config, etc):
  - https://github.com/larstvei/dot-emacs
  - https://www.youtube.com/playlist?list=PL9a5xOjVw3jajVLC-539iAZINvOpRhHfz

* Prathamesh's dotemacs:
https://github.com/prathamesh-sonpatki/dotemacs

And some others I can't recollect.

___


* Blog: [http://tejasbubane.github.io/](http://tejasbubane.github.io/)

* Twitter: [@tejasbubane](https://twitter.com/tejasbubane)
