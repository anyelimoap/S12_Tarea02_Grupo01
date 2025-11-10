%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex(void);
void yyerror(const char *s);

typedef struct {
    char* nombre;
    int valor;
} Variable;

Variable tabla[100];
int total_vars = 0;

int existe(char* nombre) {
    for (int i = 0; i < total_vars; i++)
        if (strcmp(tabla[i].nombre, nombre) == 0)
            return 1;
    return 0;
}

void crear(char* nombre) {
    if (existe(nombre)) {
        printf("Error: '%s' ya existe\n", nombre);
        exit(1);
    }
    tabla[total_vars].nombre = nombre;
    tabla[total_vars].valor = 0;
    total_vars++;
}

void asignar(char* nombre, int valor) {
    for (int i = 0; i < total_vars; i++) {
        if (strcmp(tabla[i].nombre, nombre) == 0) {
            tabla[i].valor = valor;
            return;
        }
    }
    printf("Error: '%s' no fue creada\n", nombre);
    exit(1);
}

void mostrar(char* nombre) {
    for (int i = 0; i < total_vars; i++) {
        if (strcmp(tabla[i].nombre, nombre) == 0) {
            printf("%s = %d\n", nombre, tabla[i].valor);
            return;
        }
    }
    printf("Error: '%s' no fue creada\n", nombre);
}
%}

%union {
    int num;
    char* id;
    void (*accion)();
}

%token <id> IDENTIFICADOR
%token <num> NUMERO
%token CREAR ASIGNAR PUNTOYCOMA
%token MOSTRAR

%token SI ENTONCES FIN IGUAL
%type <num> condicion
%type <accion> instruccion

%%

programa:
    | programa instruccion
    ;

bloqueInstrucciones:
      instruccion
    | bloqueInstrucciones instruccion
    ;

instruccion:
      CREAR IDENTIFICADOR PUNTOYCOMA     { crear($2); }
    | IDENTIFICADOR ASIGNAR NUMERO PUNTOYCOMA { asignar($1, $3); }
    | MOSTRAR IDENTIFICADOR PUNTOYCOMA   { mostrar($2); }
    | SI condicion ENTONCES bloqueInstrucciones FIN {
        if ($2) {
        }
    }
    ;

condicion:
    IDENTIFICADOR IGUAL NUMERO {
        int encontrado = 0;
        for (int i = 0; i < total_vars; i++) {
            if (strcmp(tabla[i].nombre, $1) == 0) {
                $$ = (tabla[i].valor == $3);
                encontrado = 1;
                break;
            }
        }
        if (!encontrado) {
            printf("Error: '%s' no fue creada\n", $1);
            exit(1);
        }
    }
;

%%

int main() {
    return yyparse();
}

void yyerror(const char *s) {
    fprintf(stderr, "Error de sintaxis: %s\n", s);
}
