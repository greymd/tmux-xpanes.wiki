```
set-option -g default-command "zsh"
set -g status-right ""

set-window-option -g allow-rename off
set-window-option -g automatic-rename off
set -g pane-border-style fg=white
```

### Scene1
- Ping ... Multiple IPs
    - xpanes + ping
xpanes -c 'ping {}' 172.17.0.{1..25}

### Scene2
- Operate ... Multiple hosts
    - xpanes + SSH
xpanes -tx -c 'ssh {}' user@host{01..04}
xpanes -tx -c 'ssh {}' root@host{01..04}

### Scene3
- Session Manager ... Multiple EC2 instances
    - xpanes + AWS CLI

cat aws_instances
cat aws_instances | xpanes --cols=2 -stc 'aws ssm start-session --target {}'
xpanes --cols=2 -stc 'aws ssm start-session --target {}'

```
aws ec2 describe-instances --query 'Reservations[].Instances[].{_:InstanceId}' --output text | xpanes --cols=2 -stc 'aws ssm start-session --target {}'
```
export TMUX_XPANES_PANE_BORDER_FORMAT="#[bg=green,fg=black]i-#(cat /dev/random | gtr -dc '0-9a-f' | fold -w 17 | head -n 1)#[default]"

    cat /dev/random | gtr -dc '0-9a-f' | fold -w 16 | head -n 20 | sed 's/^/i-0/'
```
#!/bin/bash
main () {
  local _tmp="$1"
  if [[ "$_tmp" == "ssm" ]] ;then
    /usr/local/bin/aws.bak ssm start-session --target $(echo "i-061ca1f52363f247b i-03806a45a37a89aa9" | xargs -n 1 | gshuf | head -n 1)
  else
    echo "i-0bef8174c73879ea8 i-00bd93c2fabc879a1 i-07c8035b1962952b2 i-041a9af635a568a07 i-0bce2b1ecc5b14fa4 i-0f1dbf8a63c00fcc4 i-0764fd3b29815ef89 i-01f1e49f48f2e797c i-0876d3bf683ef2283 i-0741210db80530b8d i-0101bff6dae4f7b59 i-070f9511983ea5c75 i-0ea8854ed97caa887 i-0888d59a9cf191c9b i-0165149c009003b4c i-018eecc4c7d94812d i-0df069cab8a1e9208 i-06afaab3931caeedf i-02effa08ed344ee01 i-0c1870ba8179d2095" | xargs -n 1
  fi
}

main "$@"
```

### Scene4
- Flexible layout

xpanes -ss -c 'echo {} > /dev/null ;read' --bulk-cols=10,8,6,4,1,4,6,8,10 {1..28} xpanes {1..28}
