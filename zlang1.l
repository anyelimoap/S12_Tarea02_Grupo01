%{
#include "zlang1.tab.h"
#include <string.h>
%}

%%

"crear"         { return CREAR; }
"mostrar"       { return MOSTRAR; }
":="            { return ASIGNAR; }
";"             { return PUNTOYCOMA; }

"si"            { return SI; }
"entonces"      { return ENTONCES; }
"fin"           { return FIN; }
"=="            { return IGUAL; }

[0-9]+          { yylval.num = atoi(yytext); return NUMERO; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.id = strdup(yytext); return IDENTIFICADOR; }

[ \t\r\n]+      ; // ignorar espacios y saltos de línea

.               { printf("Caracter inesperado: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}