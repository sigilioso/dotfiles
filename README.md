# Dotfiles

## Requirements

Ubuntu:

```sh
sudo apt install stow fish neovim git fzf bat ripgrep
cargo install zoxide --locked
```

Mac:

```sh
brew install stow fish neovim git fzf bat ripgrep
cargo install zoxide --locked
```

Switch to fish shell (needs restart):

```sh
chsh --shell $(which fish)
```

## stow usage

Each top-level folder (`fish`, `git`, `vim`, `zed`) is a stow package that mirrors `$HOME`. For example, `fish/.config/fish/...` is linked to `~/.config/fish/...`.

Run stow from the repo root, which is expected to live directly under `$HOME` (e.g. `~/dotfiles`) so the default target (the parent directory) is `$HOME`:

```sh
cd ~/dotfiles
stow fish git vim zed   # or only the packages you need
```

If the repo lives elsewhere, set the target explicitly: `stow -d <repo> -t ~ <package>`.

[.stowrc](./.stowrc) sets `-v` (verbose) and `--no-folding`. The latter links individual files instead of whole directories, so local-only files (e.g. fish's `fish_variables`) don't end up in the repository.

Useful variants:

```sh
stow -n fish       # dry run, show what would be linked
stow -R fish       # restow, run after adding or removing files in a package
stow -D fish       # unstow, remove the symlinks
stow --adopt fish  # move conflicting real files into the repo, then link
```

If a real file already exists at a target path, stow reports a conflict and links nothing. Move it away, or use `--adopt` and then review `git diff`, since `--adopt` overwrites the repo copy with the one on disk.


## fish

Install [fisher plugin manager](https://github.com/jorgebucaran/fisher) and plugins

```sh
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source 
fisher update
```


## git

```sh
git config --global include.path $HOME/.config/git/gitconfig.static
git config --global user.name "<your-name>"
git config --global user.email <your@email>
```

## vim

```sh
vim -c "PlugInstall"
```
