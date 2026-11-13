# Third-party notices

Both grammars come from https://github.com/microsoft/vscode at commit
`f1cf69d99b6b7fd31d3b5cbb00aad92eef650751`, licensed under the MIT License, copyright Microsoft
Corporation; the full text is in each folder's `LICENSE.txt`.

## Make grammar (`third_party/vscode-make/make.tmLanguage.json`, derived in `syntaxes/grammar.tmLanguage.json`)

TextMate grammar for Makefiles from `extensions/make/syntaxes/make.tmLanguage.json`, itself
converted from https://github.com/fadeevab/make.tmbundle (commit
`1d4c0b541959995db098df751ffc129da39a294b`). `third_party/vscode-make/` holds the file unchanged;
`syntaxes/grammar.tmLanguage.json` is the working copy, with these changes:

- Recipe lines (`meta.scope.recipe.makefile`) are highlighted by the embedded shell grammar below.
  VS Code's grammar does not embed a shell in recipes.
- A new `recipe-dollar` rule handles `$` inside recipes: `$$` is Make's escape for a literal `$`, so
  `$$VAR`, `$${VAR}` and `$$(cmd)` are shell expansions, while a single `$` is still a Make variable.
- `::=`, `:::=` and `!=` count as assignment operators, also after `define`.
- The recipe rule ends with a zero-width `(?<!\\)$` so the last character of a line keeps its shell
  scope, and `target: dep ; command` highlights its command as a recipe.
- `recipe-quoted-dollar`: Make variables are highlighted inside shell single quotes, where Make
  still expands them.

## Shell grammar (`third_party/vscode-shell/shell-unix-bash.tmLanguage.json`)

TextMate grammar for shell scripts from `extensions/shellscript/syntaxes/shell-unix-bash.tmLanguage.json`
(itself from https://github.com/textmate/shell-script.tmbundle). Used to highlight Makefile recipes.
Changes: its `scopeName` is `source.make-embedded-shell` instead of `source.shell`, so it cannot
collide with another shell grammar, and the `variable` and `interpolation` rules start with an
include of the Make grammar's `recipe-dollar`, so Make variables and `$$` still work inside quotes
and command substitutions. Further changes, all for recipes:

- `normal_statement` and `comment` also accept the recipe's tab and `@` / `-` / `+` prefix as the
  start of a line, so the first command and comment-only lines keep their shell scopes.
- `normal_statement` does not begin on a bare `\` line continuation, which upstream keeps open
  across lines and so never reaches the `fi` or `done` that closes an enclosing block.
- Quoted strings also end at an unescaped end of line, since a Makefile recipe line ends there.
- Single-quoted strings include `recipe-quoted-dollar` (see above).
Upstream also has two includes with no rule behind them (vscode-textmate ignores them, Orca's
loader refuses the grammar): `#line_continuation_character` now points at the existing
`#line_continuation` rule, and `#arithmetic_dollar` is removed, since `$(` is already handled by
`#subshell_dollar` and `$((` inside recipes by the Make grammar's `recipe-dollar`.
