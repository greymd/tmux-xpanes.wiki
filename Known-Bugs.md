Multi-byte characters are not supported
------------------
It seems that only tmux 2.4 and over support multibyte characters.
Please refer to the comment of this issue: https://github.com/greymd/tmux-xpanes/issues/21
As for other versions, command with any multi-byte characters like this does not work.

```
$ xpanes -c 'echo {}' "あ" "い" "う"
```

Because of the `tmux send-keys` does not support it.
Issue: https://github.com/greymd/tmux-xpanes/issues/21

| tmux version  |
| ------------  |
| less than or equal to 2.3 |


Logging feature
------------------

Logging feature provided by `--log` option does not work correctly in case of particular tmux versions.

| tmux version | Description |
| ------------ | ------ |
| tmux 1.8     | Logging is not started with `--stay` option. After attaching tmux session, logging starts correctly. |
| tmux 2.3     | Because of the known bug (https://github.com/tmux/tmux/issues/594). Log files will be corrupted one. |