### [terminal-parrot](https://github.com/jmhobbs/terminal-parrot)

```sh
$ yes terminal-parrot | head -n 25 | xpanes -e 
```

![terminal-parrot_movie.gif](https://raw.githubusercontent.com/wiki/greymd/tmux-xpanes/img/terminal-parrot_movie.gif)

### [sl](https://github.com/mtoyoda/sl)

```
$ yes 'sleep 0.$(( RANDOM % 10 )); sl -l' | head | xpanes -se -R10
```

![sl_movie.gif](https://raw.githubusercontent.com/wiki/greymd/tmux-xpanes/img/sl_movie.gif)