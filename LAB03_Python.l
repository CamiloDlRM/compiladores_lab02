%{
#include <stdio.h>
#include <string.h>
#include "y.tab.h"

int linea = 1;
int columna = 1;
extern FILE *yyin;
extern FILE *yyout;
%}

%option noyywrap

DIGIT           [0-9]
LETTER          [a-zA-Z]
UNDERSCORE      _
INTEGER         [+-]?{DIGIT}+
LONGINTEGER     {INTEGER}[lL]
POINTFLOAT      ({DIGIT}+\.{DIGIT}*|{DIGIT}*\.{DIGIT}+)
EXPONENTFLOAT   ({DIGIT}+|{POINTFLOAT})[eE][+-]?{DIGIT}+
FLOATNUMBER     ({POINTFLOAT}|{EXPONENTFLOAT})
IMAGNUMBER      ({INTEGER}|{FLOATNUMBER})[jJ]
IDENTIFIER      ({LETTER}|{UNDERSCORE})({LETTER}|{DIGIT}|{UNDERSCORE})*
STRING          (\"[^\"\n]*\"|\'[^\'\n]*\')
WHITESPACE      [ \t]+
NEWLINE         \n
COMMENT         #[^\n]*

%%

"and"           { columna += yyleng; return AND; }
"break"         { columna += yyleng; return BREAK; }
"continue"      { columna += yyleng; return CONTINUE; }
"def"           { columna += yyleng; return DEF; }
"elif"          { columna += yyleng; return ELIF; }
"else"          { columna += yyleng; return ELSE; }
"for"           { columna += yyleng; return FOR; }
"if"            { columna += yyleng; return IF; }
"import"        { columna += yyleng; return IMPORT; }
"in"            { columna += yyleng; return IN; }
"is"            { columna += yyleng; return IS; }
"not"           { columna += yyleng; return NOT; }
"or"            { columna += yyleng; return OR; }
"pass"          { columna += yyleng; return PASS; }
"print"         { columna += yyleng; return PRINT; }
"return"        { columna += yyleng; return RETURN; }
"while"         { columna += yyleng; return WHILE; }
"range"         { columna += yyleng; return RANGE; }
"True"          { columna += yyleng; return TRUE; }
"False"         { columna += yyleng; return FALSE; }
"len"           { columna += yyleng; return LEN; }

"+"             { columna += yyleng; return PLUS; }
"-"             { columna += yyleng; return MINUS; }
"*"             { columna += yyleng; return MULT; }
"**"            { columna += yyleng; return POWER; }
"/"             { columna += yyleng; return DIV; }
"//"            { columna += yyleng; return FLOORDIV; }
"%"             { columna += yyleng; return MOD; }

"<<"            { columna += yyleng; return LSHIFT; }
">>"            { columna += yyleng; return RSHIFT; }
"&"             { columna += yyleng; return AMPERSAND; }
"|"             { columna += yyleng; return PIPE; }
"^"             { columna += yyleng; return CARET; }
"~"             { columna += yyleng; return TILDE; }

"<"             { columna += yyleng; return LT; }
">"             { columna += yyleng; return GT; }
"<="            { columna += yyleng; return LE; }
">="            { columna += yyleng; return GE; }
"=="            { columna += yyleng; return EQ; }
"!="            { columna += yyleng; return NE; }
"<>"            { columna += yyleng; return NE; }

"("             { columna += yyleng; return LPAREN; }
")"             { columna += yyleng; return RPAREN; }
"["             { columna += yyleng; return LBRACKET; }
"]"             { columna += yyleng; return RBRACKET; }
"="             { columna += yyleng; return ASSIGN; }
";"             { columna += yyleng; return SEMICOLON; }
","             { columna += yyleng; return COMMA; }
":"             { columna += yyleng; return COLON; }
"."             { columna += yyleng; return DOT; }

">>="           { columna += yyleng; return RSHIFTASSIGN; }
"<<="           { columna += yyleng; return LSHIFTASSIGN; }
"+="            { columna += yyleng; return PLUSASSIGN; }
"-="            { columna += yyleng; return MINUSASSIGN; }
"*="            { columna += yyleng; return MULTASSIGN; }
"/="            { columna += yyleng; return DIVASSIGN; }
"//="           { columna += yyleng; return FLOORDIVASSIGN; }
"&="            { columna += yyleng; return ANDASSIGN; }
"|="            { columna += yyleng; return ORASSIGN; }
"^="            { columna += yyleng; return XORASSIGN; }
"**="           { columna += yyleng; return POWERASSIGN; }
"%="            { columna += yyleng; return MODASSIGN; }

{IMAGNUMBER}    { columna += yyleng; yylval.str = strdup(yytext); return IMAGNUMBER; }
{FLOATNUMBER}   { columna += yyleng; yylval.str = strdup(yytext); return FLOATNUMBER; }
{LONGINTEGER}   { columna += yyleng; yylval.str = strdup(yytext); return LONGINTEGER; }
{INTEGER}       { columna += yyleng; yylval.str = strdup(yytext); return INTEGER; }
{STRING}        { columna += yyleng; yylval.str = strdup(yytext); return STRING; }
{IDENTIFIER}    { columna += yyleng; yylval.str = strdup(yytext); return IDENTIFIER; }

{WHITESPACE}    { columna += yyleng; }
{COMMENT}       { columna += yyleng; }
{NEWLINE}       { linea++; columna = 1; return NEWLINE; }

.               {
                    fprintf(stderr, "Error léxico en línea %d, columna %d: carácter no reconocido '%s'\n",
                            linea, columna, yytext);
                    columna += yyleng;
                }

%%
