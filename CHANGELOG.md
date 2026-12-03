# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Removed

- Remove the legacy Bash executable, `,ls.sh`.

## [2.2.1] - 2026-12-02

### Fixed

- List explicitly named hidden files and report missing hidden paths.
- Measure explicitly named directory symlinks as links in disk-usage mode.
- Escape literal backslashes to distinguish them from escaped control characters.
- Accept options between path arguments.
- Keep modification times from rounding up across minute boundaries.

### Performance

- Defer recursive disk-usage calculation until after sorting unless sorting
  by size, and stop once the listing reaches its limit.
- Reuse metadata already read for each entry when calculating disk usage.

## [2.2.0] - 2026-10-31

### Added

- `-d` as the short form of `--disk-usage`.
- `-D` as the short form of `--directories-first`.
- `-H` as the short form of `--human-readable`.
- `-b` as the short form of `--bytes`.
- `-V` as the short form of `--version`.

### Changed

- Reassigned `-d` from directories-first grouping to disk-usage calculation.

## [2.1.1] - 2026-10-31

### Changed

- `-h` now displays help, matching `--help`.
- Human-readable output remains the default and is still available explicitly
  through `--human-readable`.

## [2.1.0] - 2026-10-31

### Added

- Bash tab completion for options, sort keys, common limits, and paths.
- `--bytes` option for displaying raw byte counts.

### Changed

- Human-readable sizes are now enabled by default.

## [2.0.0] - 2026-10-30

### Added

- Python implementation with no third-party dependencies.
- Sorting by modification time, name, size, extension, or entry type.
- Configurable result limits, including unlimited output.
- Reverse sorting and directories-first grouping.
- Optional hidden-entry display.
- Human-readable sizes and recursive allocated disk usage.
- Support for files, directories, and multiple input paths.
- Safe display of spaces, Unicode, and control characters in filenames.
- Standard `--help` and `--version` output.

### Changed

- Replaced the main Bash implementation with Python.
- Hidden entries are omitted by default, matching conventional `ls` behavior.
- Version information is now displayed only when requested with `--version`.

### Fixed

- Filenames containing newlines no longer break entry processing.
- Invalid limits and inaccessible paths now produce nonzero exit statuses.
- Errors are reported instead of being silently discarded.

### Preserved

- The original version 1.1.0 Bash implementation as `,ls.sh`.
- The default behavior of showing the 10 newest entries.

## [1.1.0] - Historical

### Added

- Initial Bash implementation.
- Newest-first listing of up to 10 entries.
- Human-readable sizes and modification timestamps.
