`toon` converts piped JSON, JSONC, and NDJSON into TOON for people preparing compact structured text. It preserves object order and exact large integer digits.

# What It Does

- **Convert structured text:** Read stdin and print TOON with two-space indentation and comma delimiters.
- **Read commented JSON:** Accept one JSONC document, including arrays and trailing commas.
- **Combine streams:** Turn consecutive JSON values into one top-level array.

# How It Works

- Pipe JSON into `toon`, or redirect a JSON file into stdin.
- Read the converted document from stdout or redirect it to a file.
- Read failures once from stderr; a failed conversion returns exit status 1.

# How it Really Works

- Input is UTF-8, with one optional leading BOM. The whole document is held in memory. Ill-formed bytes and unpaired surrogate escapes inside strings become U+FFFD.
- Output follows TOON 4.1. Releases before 1.1.0 wrote the TOON 2.x layout, which current decoders reject or misread for nested lists, empty objects in lists, and arrays under an empty key.
- Consecutive values need a delimiter: `{}{}` and `1 2` are two values, `01` and `truefalse` are errors. Nesting deeper than 512 arrays or 256 objects (an object counts twice) is an error.
- Object keys retain their input order. Duplicate keys return an error, including escaped spellings of the same key.
- Integers outside ±9007199254740991 become quoted decimal strings. Decimal and exponent values use binary64 precision; numeric overflow becomes the original quoted numeric string.
- JSONC accepts comments and trailing commas in a single document. Other JSON5 syntax returns an error.
- Conversion makes no network requests and changes no files. Successful output ends in a newline.
- `AGENT=1` selects compact help and error formatting; converted data is the same in both modes. Interactive stdin returns an error directing you to pipe input.

# Installation

Download the archive for your platform from [GitHub Releases](https://github.com/alexgorbatchev/toon-cli/releases) and put the `toon` executable on `PATH`. Releases cover Linux, macOS, and Windows on amd64 and arm64. Contributor commands are in [AGENTS.md](AGENTS.md). The last Go revision is on the `go-legacy` branch.

# Quick Start

```sh
printf '{"name":"Ada","id":1}\n' | toon
printf '{"id":1}\n{"id":2}\n' | toon
toon < input.json > output.toon
```

Sample Output for the first command:

```text
name: Ada
id: 1
```

# Options & Flags

| Flag | Short | Default | Description |
| :--- | :--- | :--- | :--- |
| `--help` | `-h` | `false` | Print help |
| `--version` | `-V` | `false` | Print the raw version |

`toon skill` prints the installation command and URL for the operational reference at [skills/toon/SKILL.md](skills/toon/SKILL.md).

# License

[MIT License](LICENSE), copyright 2026 Alex Gorbatchev.
