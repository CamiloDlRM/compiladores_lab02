%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern int linea;
extern int columna;
extern FILE *yyin;
extern FILE *yyout;

int yylex(void);
void yyerror(const char *s);

int errores = 0;
int lineas_error[1000];
int num_lineas_error = 0;
char *archivo_entrada = NULL;

void registrar_error(int num_linea);
%}

%union {
    char *str;
    int num;
}

%token <str> IDENTIFIER INTEGER LONGINTEGER FLOATNUMBER IMAGNUMBER STRING
%token AND BREAK CONTINUE DEF ELIF ELSE FOR IF IMPORT IN IS NOT OR PASS PRINT RETURN WHILE RANGE
%token TRUE FALSE LEN
%token PLUS MINUS MULT POWER DIV FLOORDIV MOD
%token LSHIFT RSHIFT AMPERSAND PIPE CARET TILDE
%token LT GT LE GE EQ NE
%token LPAREN RPAREN LBRACKET RBRACKET ASSIGN SEMICOLON COMMA COLON DOT
%token RSHIFTASSIGN LSHIFTASSIGN PLUSASSIGN MINUSASSIGN MULTASSIGN DIVASSIGN
%token FLOORDIVASSIGN ANDASSIGN ORASSIGN XORASSIGN POWERASSIGN MODASSIGN
%token NEWLINE INDENT DEDENT

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE
%nonassoc ELIF

%left OR
%left AND
%left NOT
%left PIPE
%left CARET
%left AMPERSAND
%left EQ NE
%left LT GT LE GE IS
%left LSHIFT RSHIFT
%left PLUS MINUS
%left MULT DIV FLOORDIV MOD
%right POWER
%right TILDE

%start programa

%%

programa:
    /* vacio */
    | sentencias
    ;

sentencias:
    sentencia
    | sentencias sentencia
    ;

sentencia:
    sentencia_simple NEWLINE
    | sentencia_compuesta
    | NEWLINE
    | error NEWLINE { registrar_error(linea - 1); yyerrok; }
    ;

sentencia_simple:
    asignacion
    | expresion
    | RETURN
    | RETURN expresion
    | PASS
    | BREAK
    | CONTINUE
    | llamada_print
    | IMPORT IDENTIFIER
    ;

llamada_print:
    PRINT LPAREN RPAREN
    | PRINT LPAREN lista_expresiones RPAREN
    ;

sentencia_compuesta:
    def_funcion
    | condicional
    | ciclo_for
    | ciclo_while
    ;

asignacion:
    IDENTIFIER ASSIGN expresion
    | lista_identificadores ASSIGN lista_expresiones
    | IDENTIFIER operador_asignacion expresion
    ;

operador_asignacion:
    PLUSASSIGN
    | MINUSASSIGN
    | MULTASSIGN
    | DIVASSIGN
    | FLOORDIVASSIGN
    | MODASSIGN
    | POWERASSIGN
    | ANDASSIGN
    | ORASSIGN
    | XORASSIGN
    | LSHIFTASSIGN
    | RSHIFTASSIGN
    ;

lista_identificadores:
    IDENTIFIER COMMA IDENTIFIER
    | lista_identificadores COMMA IDENTIFIER
    ;

lista_expresiones:
    expresion
    | lista_expresiones COMMA expresion
    ;

def_funcion:
    DEF IDENTIFIER LPAREN RPAREN COLON NEWLINE bloque
    | DEF IDENTIFIER LPAREN parametros RPAREN COLON NEWLINE bloque
    ;

parametros:
    IDENTIFIER
    | parametros COMMA IDENTIFIER
    ;

bloque:
    INDENT sentencias_indentadas DEDENT
    ;

sentencias_indentadas:
    sentencia
    | sentencias_indentadas sentencia
    ;

condicional:
    IF expresion_booleana_completa COLON NEWLINE bloque %prec LOWER_THAN_ELSE
    | IF expresion_booleana_completa COLON NEWLINE bloque ELSE COLON NEWLINE bloque
    | IF expresion_booleana_completa COLON NEWLINE bloque elif_lista
    | IF expresion_booleana_completa COLON NEWLINE bloque elif_lista ELSE COLON NEWLINE bloque
    ;

elif_lista:
    ELIF expresion_booleana_completa COLON NEWLINE bloque
    | elif_lista ELIF expresion_booleana_completa COLON NEWLINE bloque
    ;

ciclo_for:
    FOR IDENTIFIER IN secuencia COLON NEWLINE bloque
    ;

ciclo_while:
    WHILE expresion_booleana_completa COLON NEWLINE bloque
    ;

secuencia:
    lista
    | RANGE LPAREN expresion RPAREN
    | RANGE LPAREN expresion COMMA expresion RPAREN
    | IDENTIFIER
    ;

expresion:
    expresion_aritmetica
    | STRING
    | lista
    | IDENTIFIER
    | llamada_funcion
    | expresion_booleana_completa
    ;

expresion_booleana_completa:
    valor_booleano
    | expresion_booleana
    | LPAREN expresion_booleana RPAREN
    ;

valor_booleano:
    TRUE
    | FALSE
    ;

expresion_booleana:
    expresion operador_comparacion expresion
    | expresion_booleana AND expresion_booleana
    | expresion_booleana OR expresion_booleana
    | NOT expresion_booleana
    | IDENTIFIER IS IDENTIFIER
    | IDENTIFIER IS NOT IDENTIFIER
    ;

expresion_aritmetica:
    termino
    | expresion_aritmetica PLUS termino
    | expresion_aritmetica MINUS termino
    | expresion_aritmetica MULT termino
    | expresion_aritmetica DIV termino
    | expresion_aritmetica FLOORDIV termino
    | expresion_aritmetica MOD termino
    | expresion_aritmetica POWER termino
    | expresion_aritmetica LSHIFT termino
    | expresion_aritmetica RSHIFT termino
    | expresion_aritmetica AMPERSAND termino
    | expresion_aritmetica PIPE termino
    | expresion_aritmetica CARET termino
    ;

termino:
    factor
    | MINUS factor
    | PLUS factor
    | TILDE factor
    ;

factor:
    INTEGER
    | LONGINTEGER
    | FLOATNUMBER
    | IMAGNUMBER
    | IDENTIFIER
    | IDENTIFIER LBRACKET expresion RBRACKET
    | llamada_funcion
    | LPAREN expresion RPAREN
    ;

operador_comparacion:
    LT
    | GT
    | LE
    | GE
    | EQ
    | NE
    ;

lista:
    LBRACKET RBRACKET
    | LBRACKET lista_expresiones RBRACKET
    ;

llamada_funcion:
    IDENTIFIER LPAREN RPAREN
    | IDENTIFIER LPAREN lista_expresiones RPAREN
    | LEN LPAREN expresion RPAREN
    ;

%%

void yyerror(const char *s) {
    errores++;
}

void registrar_error(int num_linea) {
    int i;
    int ya_existe = 0;

    for (i = 0; i < num_lineas_error; i++) {
        if (lineas_error[i] == num_linea) {
            ya_existe = 1;
            break;
        }
    }

    if (!ya_existe && num_lineas_error < 1000) {
        lineas_error[num_lineas_error++] = num_linea;
    }
}

int compara_enteros(const void *a, const void *b) {
    return (*(int*)a - *(int*)b);
}

int main(int argc, char **argv) {
    FILE *salida;
    int i;

    if (argc < 2) {
        fprintf(stderr, "Uso: %s <archivo_entrada>\n", argv[0]);
        return 1;
    }

    archivo_entrada = argv[1];
    yyin = fopen(archivo_entrada, "r");

    if (!yyin) {
        fprintf(stderr, "Error: No se puede abrir el archivo '%s'\n", archivo_entrada);
        return 1;
    }

    yyparse();

    fclose(yyin);

    salida = fopen("salida.txt", "w");
    if (!salida) {
        fprintf(stderr, "Error: No se puede crear el archivo de salida\n");
        return 1;
    }

    fprintf(salida, "Prueba con el archivo de entrada\n");

    if (num_lineas_error == 0) {
        fprintf(salida, "0 errores\n");
    } else {
        qsort(lineas_error, num_lineas_error, sizeof(int), compara_enteros);

        for (i = 0; i < num_lineas_error; i++) {
            fprintf(salida, "línea %d error\n", lineas_error[i]);
        }
    }

    fclose(salida);

    printf("Análisis completado. Resultado en salida.txt\n");

    if (num_lineas_error == 0) {
        printf("0 errores sintácticos encontrados\n");
    } else {
        printf("%d línea(s) con errores sintácticos\n", num_lineas_error);
    }

    return 0;
}