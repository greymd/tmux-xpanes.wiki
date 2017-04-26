Exit Status
==================

| Description                                | Exit status   |
| -------------                              | ------------- |
| Exit successfully                          | 0             |
| Undefined or General errors.               | 1             |
| Invalid option/argument.                   | 4             |
| Cannot open tty to attach new session.     | 5             |
| Failed to create a directory of logs.      | 20            |
| File path is given as a directory of logs. | 21            |
| Required commands are not found.           | 127           |
| Terminated by Ctl-C or SIGINT.             | 130           |