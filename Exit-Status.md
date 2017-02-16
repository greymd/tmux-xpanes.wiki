Exit Status
==================

| Description                                | Exit status   |
| -------------                              | ------------- |
| Exit successfully                          | 0             |
| Undefined or General errors                | 1             |
| Invalid option/argument                    | 4             |
| No arguments are given                     | 5             |
| Failed to create a directory for logs      | 20            |
| File path is given as a directory for logs | 21            |
| Given directory is not writable            | 22            |
| Necessary commands are not found           | 127           |
| Terminated by Ctl-C                        | 130           |