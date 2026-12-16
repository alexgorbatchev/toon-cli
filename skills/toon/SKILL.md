---
name: toon
description: Convert JSON, JSONC, or NDJSON from stdin into ordered TOON output with the toon CLI.
author: alexgorbatchev
metadata:
  created_on: 2026-10-14 15:08
  last_modified: 2026-12-16 08:06
  status: current
---

# Usage

`toon < input.json > output.toon` reads UTF-8 stdin and prints TOON 4.1 and a newline. It takes no positional arguments, and interactive stdin is an error.

- Input is JSON, one JSONC document (comments, trailing commas), or consecutive JSON values such as NDJSON, which become one top-level array. JSON5 extensions and duplicate object keys are errors. One leading BOM and surrounding whitespace are accepted.
- Object field order is preserved. Integers beyond ±9007199254740991 become exact decimal strings; decimals use binary64 precision, zero becomes `0`, and overflow keeps the original numeric string. Ill-formed UTF-8 and unpaired surrogate escapes in strings become U+FFFD.
- Nesting deeper than 512 arrays or 256 objects (an object counts twice) is an error. All input is read into memory first.
- Exit 0 on success; invalid input, arguments, interactive stdin and read/write failures exit 1 with one error on stderr (`ERR:` with `AGENT=1`, `true` or `yes`). Output data is identical in both modes.

Flags: `--help`, `-h` (bool, default false) on every command; `--version`, `-V` (bool, default false) prints the raw version and cannot be combined with other options. Generated commands: `toon help`, `toon completion <shell>`, `toon skill` (prints the install command offline) and `toon skill install <dir>` (installs with Git into `<dir>/toon`, refuses an existing one, prints `installed: <path>`).

## Contributing fixes

When you verify a bug in this tool or a mismatch between this skill and the tool, fix it in
<https://github.com/alexgorbatchev/toon-cli> with a regression test that fails without the fix, and open a
pull request. Use a minimal sanitized reproduction; keep raw logs, transcripts, credentials, private
endpoints and caller data out of the pull request.
