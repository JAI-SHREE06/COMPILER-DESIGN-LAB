# CS4501 – Compiler Design Lab

All 10 experiments from the CS4501 Compiler Design lab manual (Chennai Institute of
Technology), built and verified end-to-end using **FLEX** and **BISON** on Ubuntu 24.

Every experiment below was actually compiled and run in a clean environment (not just
copied from the manual) — the captured `output.txt` in each folder is real program
output, not the manual's sample output.

## Requirements

```bash
sudo apt install flex bison gcc
```

## Build & run everything

```bash
chmod +x build_all.sh
./build_all.sh
```

Or build an individual experiment, e.g.:

```bash
cd exp6
bison -d cal.y
flex cal.l
gcc lex.yy.c cal.tab.c -o calc -lfl
echo "2+2" | ./calc
```

## Experiments

| # | Folder | Title |
|---|--------|-------|
| 1 | `exp1`  | Lexical analyzer recognizing identifiers, constants, comments, operators + symbol table |
| 2 | `exp2`  | Lexical analyzer for keywords, identifiers, numbers, operators, delimiters, preprocessor directives |
| 3 | `exp3`  | Recognize a valid arithmetic expression (+, -, *, /) |
| 4 | `exp4`  | Recognize a valid variable name (letter followed by letters/digits) |
| 5 | `exp5`  | Recognize valid C control-structure syntax (if/else, while, for, switch-case) |
| 6 | `exp6`  | Calculator using LEX + YACC |
| 7 | `exp7`  | Three-address code (TAC) generator |
| 8 | `exp8`  | Type checking with a symbol table |
| 9 | `exp9`  | Code optimization: constant folding, strength reduction, algebraic simplification |
| 10 | `exp10` | Compiler back-end: TAC → 8086 assembly |

## Bugs found in the original manual and fixed here

Two experiments, as literally transcribed from the manual, do not work. Both are fixed
in this repo (the fix is called out in a comment at the top of the relevant `.y` file):

- **Exp 5 (`control.y`)** — the grammar had no base case: every `stmt` required
  another nested `if/while/for/switch`, so Bison refused to build it
  (`start symbol program does not derive any sentence`). Added `simple_stmt`
  (assignment) and `block` (`{ ... }`) productions so `stmt` can actually terminate,
  matching the manual's own sample input `if (x < 5) { y = 10; }`.

- **Exp 6 (`cal.l` / `cal.y`)** — `cal.y` does `#define YYSTYPE double`, but that
  `#define` only affects the generated `cal.tab.c`, not the generated `cal.tab.h`
  header that `cal.l` includes. So `cal.tab.h` fell back to its default
  `typedef int YYSTYPE`, and `yylval` in the lexer was written/read as different
  types in the two generated files — silently corrupting every parsed number
  (e.g. `2+2` produced garbage like `1.97626e-323` instead of `4`). Fixed by adding
  `#define YYSTYPE double` in `cal.l` before it includes `cal.tab.h`.

All other experiments matched the manual's expected output exactly, unmodified.

## Notes

- `exp5` and `exp8` produce harmless `shift/reduce conflict` warnings from Bison
  (the grammars are ambiguous in minor ways, e.g. dangling-else), but they still
  parse the intended inputs correctly.
- Generated files (`lex.yy.c`, `*.tab.c`, `*.tab.h`) and compiled binaries are not
  committed (see `.gitignore`) — run `build_all.sh` to regenerate them.
