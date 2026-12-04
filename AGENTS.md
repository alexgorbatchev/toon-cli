---
created_on: 2026-10-14 15:05
last_modified: 2026-11-30 13:00
status: current
---

# toon

Independent stdin-only Rust JSON, JSONC, and NDJSON to TOON converter. The last Go revision is on the `go-legacy` branch.

## Commands

- Prepare development dependencies: `just setup`.
- Build: `just build`, producing `bin/toon`.
- Run: `printf '{"name":"Ada","id":1}\n' | just run`.
- Agent mode: `printf '{"id":1}\n' | just run-ai`.
- Test: `just test`; lint: `just lint`; full gate: `just check`.
- Coverage: `just coverage`, at least 90% lines.
- CI (`.github/workflows/ci.yml`) runs `just check`; pushing a `v*` tag packages and publishes release archives (`.github/workflows/release.yml`).

## Contracts

- Use native jsonc-parser ASTs to retain numeric lexemes and detect duplicate keys before insertion. Use ordered serde_json maps and native serde_toon encoding.
- Keep JSONC single-document; count JSON documents independently of their value type. Arrays are valid single documents.
- Preserve exact integer digits outside ±9007199254740991 as strings before native TOON encoding. Decimal and exponent values follow binary64 semantics; overflow remains a string.
- Configure JSONC explicitly: allow comments and trailing commas, and reject the additional JSON5 defaults of jsonc-parser.
- Keep output in the TOON version that serde_toon implements. Do not reproduce the Go encoder's TOON 2.x layout; current decoders cannot read it.
- Run `normalize_lexemes` before jsonc-parser: it rejects raw control characters in strings and non-JSON whitespace, which jsonc-parser accepts, and replaces unpaired surrogate escapes, which it rejects.
- Keep conversion stdin-only. Native clap handles all arguments and shared cli-command-kit handles help, skill pointers, and agent mode. Report errors once at `entry` and return output-write failures.
- Update `skills/toon/SKILL.md` and its `last_modified` whenever commands, arguments, flags, defaults, accepted formats, environment variables, output, or side effects change. Verify coverage against live command metadata.
- For executable behavior changes, add or update meaningful behavioral tests and apply the coverage scope and metrics in the `programming` skill. Prove tests with disabled behavior, restore it, and rerun the gate.
- Keep temporary evidence under `.tmp/`; scope formatters to this project. Keep progress outside agent instructions.
