# Make for Orca

Syntax highlighting for GNU Makefiles: `Makefile`, `GNUmakefile` (any letter case, so `makefile` too), `*.mk`, `*.make` and `*.mak`.

![Makefile highlighting in a dark theme](docs/screenshot.png)

*The screenshot is a render of this grammar's tokens on a made-up Makefile, not a capture of Orca's window.*

## What it highlights

- Targets, pattern rules (`%.o: %.c`), static pattern and double-colon rules, special targets
  (`.PHONY`, `.DEFAULT_GOAL`, `.SUFFIXES`, ...), prerequisites and `%` / `*` placeholders.
- Every assignment operator (`=`, `:=`, `::=`, `?=`, `+=`, `!=`), `export`, `unexport`, `override`, `private`.
- Variable references `$(VAR)`, `${VAR}`, `$x`, automatic variables (`$@ $< $^ $+ $? $* $%`), and
  built-in functions (`$(shell ...)`, `$(patsubst ...)`, `$(foreach ...)`, `$(call ...)`, `$(if ...)`,
  `$(wildcard ...)`, ...), including nested ones.
- `define` ... `endef`, `ifeq` / `ifneq` / `ifdef` / `ifndef` / `else` / `endif`, `include`,
  `-include`, `sinclude`, `vpath`.
- `#` comments, including trailing ones, and `\` line continuations.
- Recipes: the `@`, `-` and `+` prefixes, and the command itself as shell (a bundled MIT-licensed
  bash grammar), with Make variables highlighted inside shell strings and `$$` handled as the
  escape it is: `$$VAR`, `$${VAR}` and `$$(cmd)` are shell expansions.

## What it does not do

- Recipes must be indented with real tabs, but Orca's language configuration has no tab or
  indentation setting, so the plugin cannot make the editor insert tabs. Orca's editor uses its
  own indentation settings and detects them from the file; check that tabs are inserted.
- `load`, `.RECIPEPREFIX` and other rarely used directives are not highlighted, and conditionals
  are not checked for balance.
- Recipes are highlighted as shell line by line (plus `\` continuations). An unclosed `$(`, `${`
  or backtick in a recipe can still color the lines after it.
- A multi-line `define` body is highlighted as Make, not as shell.
- Extension-less names other than `Makefile` and `GNUmakefile` are not recognized.
- No linting or validation.

## Install

From a clone:

```sh
orca plugin install /path/to/orca-make-syntax
```

Or, while developing, `orca plugin dev load .`. Content-only plugins need no approval.

## Development

```sh
orca plugin validate .
orca plugin check .
```

`fixtures/Makefile` is a made-up realistic Makefile and `fixtures/edge-cases.mk` collects awkward
spellings, for trying the grammar. Orca only accepts the TextMate grammar fields it knows (no
`injections`), so the shell is embedded by including it from the recipe rule.

## License

MIT. The bundled Make and shell grammars are MIT, copyright Microsoft; see `THIRD_PARTY_NOTICES.md`.
