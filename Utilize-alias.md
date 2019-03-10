### Behaves like AWK

Alias:
```sh
alias xpanes='xpanes -B "set {}"'
```

Command example:
```sh
echo A B C | xpanes -c 'printf "%s,%s,%s\n" $1 $2 $3'
```

Result:
```
    +-------------------------------+
    │$ printf "%s,%s,%s\n" $1 $2 $3 │
    │A,B,C                          │
    │                               │
    │                               │
    │                               │
    │                               │
    │                               │
    +-------------------------------+
```

### Get index number

Alias:
```sh
_tmp='INDEX=`tmux display -pt "${TMUX_PANE}" "#{pane_index}"`'
alias xpanes="xpanes -B '${_tmp}'"
```

Command example:
```sh
$ xpanes -sc 'echo $INDEX' _ _ _ _
```

Result:
```
    +-------------------------------+------------------------------+
    │$ echo $INDEX                  │$ echo $INDEX                 │
    │0                              │1                             │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    +-------------------------------+------------------------------+
    │$ echo $INDEX                  │$ echo $INDEX                 │
    │2                              │3                             │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    │                               │                              │
    +-------------------------------+------------------------------+
```

### Select biggest pane by default

Alias:
```sh
_tmp="tmux list-panes -F '#{pane_width} #{pane_height} #{pane_id}' | awk '{s=\$1*\$2;if(max_s<s){max_s=s;id=\$3}}END{print id}' | xargs tmux select-pane -t"
alias xpanes="xpanes -B '${_tmp}'"
```

Command example:
```sh
$ xpanes 1 2 3
```

```
    +------------------------------+------------------------------+
    │$ echo 1                      │$ echo 2                      │
    │1                             │2                             │
    │                              │                              │
    │                              │                              │
    │                              │                              │
    │                              │                              │
    │                              │                              │
    │                              │                              │
    +@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@+
    @$ echo 3                                                     @
    @3                                                            @
    @                                                             @
    @                                                             @
    @                                                             @
    @                                                             @
    @                                                             @
    @ (This pane is selected)                                     @
    +@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@+
```
