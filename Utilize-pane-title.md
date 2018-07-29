### Default

```bash
$ xpanes -t AAAAA BBBBB CCCCC
```

![png image](https://raw.githubusercontent.com/wiki/greymd/tmux-xpanes/img/default_pane_title.png)


### Show logging (`--log` option) status

`[Log]` is displayed if logging is enabled.

```bash
export TMUX_XPANES_PANE_BORDER_FORMAT="#[bg=green,fg=black] #T#{?pane_pipe,[Log],} #[default]"
```

### Show the attractive notification when the argument is `root`

```bash
$ export TMUX_XPANES_PANE_BORDER_FORMAT="#(echo #T | grep root && echo '#[bg=red,fg=white,underscore,bold,blink]ROOT#[default]')#[bg=cyan,fg=black][#T]#[default]"

$ xpanes -t -c 'ssh {}@host' user1 root user2
```

![png image](https://raw.githubusercontent.com/wiki/greymd/tmux-xpanes/img/sshroot_pane_title.png)