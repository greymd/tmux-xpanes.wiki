## With `apt-get` (For Ubuntu users)

After add PPA repository and install with `apt` command.

```sh
# Add PPA repository.
$ sudo add-apt-repository ppa:greymd/tmux-xpanes

# Installing.
$ sudo apt update
$ sudo apt install tmux-xpanes
```

## With [Homebrew](https://github.com/Homebrew/brew) (for macOS users)

```sh
# tap the repository.
$ brew tap greymd/tools

# Installing.
$ brew install tmux-xpanes
```

## With Zsh plugin managers

If you are using Zsh plugin managers, edit `.zshrc`.
After the plugin is enabled, zsh completion for `xpanes` command is activated as well.

### [zplug](https://zplug.sh)

Add this line to `~/.zshrc`.

```sh
zplug "greymd/tmux-xpanes"
```

### [Antigen](https://github.com/zsh-users/antigen)

Add this line to `~/.zshrc`.

```sh
antigen bundle "greymd/tmux-xpanes"
```

## Manual Installation

If you cannot choose any above ways, execute following commands.

Clone the source code.

```sh
$ git clone https://github.com/greymd/tmux-xpanes.git /path/to/tmux-xpanes
```

Add this line to `~/.bashrc`.

```sh
source /path/to/tmux-xpanes/activate.sh
```

## Installing without messing up `PATH`

`xpanes` command is portable command. Even if PATH does not include `xpanes` file, it works.

```sh
# Download from Github
$ wget https://raw.githubusercontent.com/greymd/tmux-xpanes/master/bin/xpanes -O /usr/local/bin/xpanes

# Let it be executable.
$ chmod +x /usr/local/bin/xpanes
```

```sh
# Execute
$ ./xpanes ARG1 ARG2 ARG3 ...
```