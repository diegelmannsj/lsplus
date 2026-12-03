# lsplus

`lsplus` is a compact, dependency-free directory listing tool with flexible
sorting and output limits. The executable is named `,ls` to follow the author's
convention of prefixing personal commands with a comma.

By default, `,ls` lists the 10 most recently modified, non-hidden entries in the
current directory. Each row contains the entry's human-readable size,
modification time, and name.

```text
6.8K  2026-10-30 18:37  ,ls
737B  2026-10-30 18:37  ,ls.sh
```

## Requirements

- Python 3.9 or newer
- Linux, macOS, or another Unix-like operating system

The tool uses only the Python standard library.

## Installation

Clone the repository and create a symlink somewhere on your `PATH`:

```bash
git clone git@github.com:diegelmannsj/lsplus.git ~/git/lsplus
mkdir -p ~/bin
ln -s ~/git/lsplus/,ls ~/bin/,ls
```

Ensure `~/bin` is included in `PATH`. Because the installed command is a
symlink, updates to the repository's `,ls` file take effect immediately.

### Bash completion

Install the included completion definition in Bash's per-user completion
directory:

```bash
mkdir -p ~/.local/share/bash-completion/completions
ln -s ~/git/lsplus/completions/,ls.bash \
  ~/.local/share/bash-completion/completions/,ls
```

New Bash sessions will load it automatically when the `bash-completion` package
is installed. To enable it in the current shell immediately, run:

```bash
source ~/git/lsplus/completions/,ls.bash
```

Completion covers option names, sort keys, common limits, and filesystem paths.

## Usage

```text
,ls [OPTIONS] [PATH ...]
```

With no path, `,ls` lists the current directory. A directory argument lists its
contents, while a file argument lists that file. Multiple paths are supported
and displayed in separate labeled sections. Options can appear between paths.
Use `--` before a path that starts with a dash. Explicitly named hidden files
are listed without `--all`, which controls the visibility of entries found
inside a directory.

| Option | Description |
| --- | --- |
| `-n NUMBER`, `--limit NUMBER` | Show at most this many entries per directory. Use `0` for no limit. |
| `-s KEY`, `--sort KEY` | Sort by `time`, `name`, `size`, `extension`, or `type`. |
| `-r`, `--reverse` | Reverse the selected sort order. |
| `-a`, `--all` | Include hidden entries. |
| `-D`, `--directories-first` | Group directories before other entries. |
| `-H`, `--human-readable` | Display sizes with units such as `K`, `M`, and `G` (default). |
| `-b`, `--bytes` | Display sizes as raw byte counts. |
| `-d`, `--disk-usage` | Show allocated disk usage, recursively for directories. |
| `-V`, `--version` | Print the installed version. |
| `-h`, `--help` | Show command help. |

Time and size sorts are descending by default, so the newest or largest entries
appear first. Name, extension, and type sorts are ascending. `--reverse` flips
the applicable order.

## Examples

Show the 20 newest entries:

```bash
,ls --limit 20
```

Show every entry alphabetically, including hidden entries:

```bash
,ls --all --limit 0 --sort name
```

Show the largest entries:

```bash
,ls --sort size
```

Show sizes as exact byte counts:

```bash
,ls --bytes
```

Show directories first and sort names in reverse order:

```bash
,ls --sort name --reverse --directories-first
```

Calculate recursive allocated disk usage for a directory:

```bash
,ls --disk-usage ~/Downloads
```

This reports allocated usage for each entry in `~/Downloads`, including
recursive totals for its subdirectories. With a limit, disk usage is
calculated only for as many entries as needed to fill the listing.
Sorting by size requires calculating usage for all candidates before
applying the limit.

List multiple locations:

```bash
,ls ~/Downloads ~/Documents README.md
```

## Filename handling

Paths are handled directly by Python rather than parsed from line-oriented shell
output. Spaces and printable Unicode characters are preserved. Control
characters such as newlines and tabs are escaped, and literal backslashes
are doubled so they can be distinguished from escape sequences.

In disk-usage mode, a symlink is measured as a link even when it is supplied
as a path argument. Hard-linked files count once within each entry's
calculation.

## Legacy Bash version

The original Bash implementation is preserved as `,ls.sh`. It remains
executable for comparison or fallback use, but new development targets the
Python `,ls` command.

## Development

Run directly from the repository:

```bash
./,ls --help
```

Check Python syntax without installing dependencies:

```bash
python3 -m py_compile ,ls
```

See [CHANGELOG.md](CHANGELOG.md) for version history.
