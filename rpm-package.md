## How to create rpm file

```bash
$ git clone https://github.com/greymd/tmux-xpanes.git

$ cd tmux-xpanes

$ sudo yum install rpm-build redhat-rpm-config rpmdevtools

$ sudo rpmbuild --undefine=_disable_source_fetch -ba tmux-xpanes.spec

## rpm file is generated
$ ls $HOME/rpmbuild/RPMS/noarch/tmux-xpanes*.rpm
/root/rpmbuild/RPMS/noarch/tmux-xpanes-3.0.0-1529443109.noarch.rpm

## Install
$ yum localinstall $HOME/rpmbuild/RPMS/noarch/tmux-xpanes*.rpm
```