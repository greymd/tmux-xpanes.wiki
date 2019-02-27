Exit Status
==================

| Description                               | Exit status |
|-------------------------------------------|-------------|
| Exit successfully                         | 0           |
| Undefined or General errors.              | 1           |
| Invalid option/argument.                  | 4           |
| Could not open tty.                       | 5           |
| Invalid layout is specified.              | 6           |
| Impossible layout(Pane will be too small).| 7           |
| Failed to create a directory for logging. | 20          |
| Directory for logging is not writable.    | 21          |
| User exit the process intentionally.      | 30          |
| Panes are closed before processing.       | 31          |
| Any of dependent command is not found.    | 127         |
