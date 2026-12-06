# Luminal

**Luminal** is a lightweight interactive file-management environment written in Bash. Start it by running `luminal`, then use short commands at the `luminal >` prompt.

## Features

- Interactive command prompt
- File and directory creation, reading, editing, copying, moving, and removal
- File metadata and recursive text search
- Basic navigation with `cd` and `pwd`
- Regular system commands are passed to Bash
- No external runtime dependencies beyond Bash and standard command-line utilities

## Installation

Tested for Bash-based environments such as Termux and Linux.

```bash
git clone https://github.com/a-bro-making-chatbot/luminal.git
cd luminal
bash install.sh
```

Restart your terminal or load your shell profile, then run:

```bash
luminal
```

If `luminal` is not found, make sure `$HOME/.local/bin` is in your `PATH`:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Commands

| Command | Description |
| --- | --- |
| `help` | Show available commands |
| `version` | Show version |
| `list [path]` | List directory contents |
| `read <file>` | Display a text file |
| `create <file>` | Create an empty file without overwriting |
| `create dir <name>` | Create a directory |
| `edit <file>` | Open a file with `$VISUAL`, `$EDITOR`, or `nano` |
| `copy <source> <destination>` | Copy a file or directory |
| `move <source> <destination>` | Move a file or directory |
| `remove <path>` | Interactively remove a file or directory |
| `info <path>` | Display file metadata |
| `search <text> [path]` | Search text recursively |
| `cd [directory]` | Change the current directory |
| `pwd` | Print the current directory |
| `exit` | Exit Luminal |

Unknown commands are executed by a child Bash process. This makes normal commands such as `date`, `uname`, and `git status` available. Be careful: system commands can modify or delete data.

> Current limitation: command arguments are separated by spaces; quoted paths containing spaces are not supported yet.

## Testing

```bash
bash tests/test.sh
```

## Uninstall

```bash
rm -f "$HOME/.local/bin/luminal"
```

You can also remove the Luminal PATH line from your shell profile if you no longer need it.

## License

see licenses folder
if you want see English license open LICENSE
licenses folder have farsi license too (LICENSEfa)
