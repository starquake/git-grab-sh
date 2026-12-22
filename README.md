# git-grab-sh

A small bash script that clones a git repository into `~/src`, organised by
domain and path:

    $ git grab codeberg.org/wezm/git-grab
    Cloning into '/home/you/src/codeberg.org/wezm/git-grab'...
    /home/you/src/codeberg.org/wezm/git-grab

It accepts `host/owner/repo`, full URLs and `git@host:owner/repo.git`. If the
directory already exists the clone is skipped. The path is always printed on
stdout.

## Install

    mkdir -p ~/.local/bin
    cp git-grab ~/.local/bin/git-grab
    chmod +x ~/.local/bin/git-grab

`~/.local/bin` must be on your `PATH` (it is by default on Fedora; on macOS add
it in `~/.zshrc`).

## Clone and cd

A script cannot change the directory of your shell, so `grab.sh` adds a `grab`
function that does:

    cp grab.sh ~/.bashrc.d/grab.sh      # Fedora
    cat grab.sh >> ~/.zshrc             # macOS

    $ grab codeberg.org/wezm/git-grab   # clones, then cd's into it

## Credits

Inspired by [git-grab](https://codeberg.org/wezm/git-grab) by Wesley Moore, a
Rust tool that does the same job with more features (clipboard support, among
others). This is an independent reimplementation in bash and shares no code
with it.
