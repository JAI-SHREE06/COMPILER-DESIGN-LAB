#!/bin/bash
# Builds and runs all 10 Compiler Design lab experiments.
# Requires: flex, bison, gcc  (Ubuntu/Debian: sudo apt install flex bison gcc)
set -e

echo "=== Exp1: Lexical analyzer with symbol table ==="
cd exp1 && flex symtab.l && gcc lex.yy.c -o symtab -lfl && ./symtab input.c && cd ..

echo -e "\n=== Exp2: Lexical analyzer (keywords/identifiers/etc.) ==="
cd exp2 && flex lexer.l && gcc lex.yy.c -o lexer -lfl && ./lexer iplex.c && cd ..

echo -e "\n=== Exp3: Valid arithmetic expression ==="
cd exp3 && bison -d art_expr.y && flex art_expr.l && gcc lex.yy.c art_expr.tab.c -o art_expr -lfl && echo "a+b*c-d/e" | ./art_expr && cd ..

echo -e "\n=== Exp4: Valid variable recognizer ==="
cd exp4 && bison -d valvar.y && flex valvar.l && gcc lex.yy.c valvar.tab.c -o valvar -lfl && echo "add1" | ./valvar && cd ..

echo -e "\n=== Exp5: Valid control structure syntax ==="
cd exp5 && bison -d control.y && flex control.l && gcc lex.yy.c control.tab.c -o control -lfl && echo "if (x < 5) { y = 10; }" | ./control && cd ..

echo -e "\n=== Exp6: Calculator ==="
cd exp6 && bison -d cal.y && flex cal.l && gcc lex.yy.c cal.tab.c -o calc -lfl && echo "2+2" | ./calc && cd ..

echo -e "\n=== Exp7: Three address code generator ==="
cd exp7 && bison -d tac.y && flex tac.l && gcc tac.tab.c lex.yy.c -o tac -lfl && echo "a = b + c * d" | ./tac && cd ..

echo -e "\n=== Exp8: Type checking ==="
cd exp8 && bison -d typecheck.y && flex typecheck.l && gcc lex.yy.c typecheck.tab.c -o typecheck -lfl && printf "int a;\nint b;\nint c;\na = b * c;\n" | ./typecheck && cd ..

echo -e "\n=== Exp9: Code optimization ==="
cd exp9 && bison -d optimize.y && flex optimize.l && gcc lex.yy.c optimize.tab.c -o optimize -lfl && ./optimize < sample_input.txt && cd ..

echo -e "\n=== Exp10: Back-end code generator (8086 ASM) ==="
cd exp10 && bison -d backend.y && flex backend.l && gcc lex.yy.c backend.tab.c -o backend -lfl && ./backend < sample_input.txt && cd ..

echo -e "\nAll experiments built and run successfully."
