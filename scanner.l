%option noyywrap

%{
#include <stdio.h>

int tokens = 0;
int lines = 1;
%}

%%

"int"|"float"|"char"|"double"|"void"   { printf("DATATYPE: %s\n", yytext); tokens++; }
"if"|"else"|"while"|"for"|"return"     { printf("KEYWORD: %s\n", yytext); tokens++; }

"True"|"False"                        { printf("BOOLEAN: %s\n", yytext); tokens++; }

[0-9]+\.[0-9]+                        { printf("NUMBER: %s\n", yytext); tokens++; }
[0-9]+                                { printf("NUMBER: %s\n", yytext); tokens++; }

[a-zA-Z_][a-zA-Z0-9_]*               { printf("IDENTIFIER: %s\n", yytext); tokens++; }

"=="|"!="|"<="|">="                  { printf("RELATIONAL OPERATOR: %s\n", yytext); tokens++; }

"="                                  { printf("ASSIGNMENT OPERATOR: %s\n", yytext); tokens++; }

"+"|"-"|"*"|"/"                      { printf("ARITHMETIC OPERATOR: %s\n", yytext); tokens++; }

"("   { printf("LEFT PARENTHESIS: %s\n", yytext); tokens++; }
")"   { printf("RIGHT PARENTHESIS: %s\n", yytext); tokens++; }
"{"   { printf("LEFT BRACE: %s\n", yytext); tokens++; }
"}"   { printf("RIGHT BRACE: %s\n", yytext); tokens++; }

\n                                   { lines++; }

[ \t]+                               { }

";" { printf("SEMICOLON: %s\n", yytext); tokens++; }

.   { printf("UNKNOWN: %s\n", yytext); tokens++; }

%%

int main(int argc, char *argv[])
{
    printf("Enter code (file or keyboard):\n\n");

    if(argc > 1)
    {
        FILE *fp = fopen(argv[1], "r");

        if(fp == NULL)
        {
            printf("Cannot open file\n");
            return 1;
        }

        yyin = fp;
    }
    else
    {
        yyin = stdin;
    }

    yylex();

    printf("\nTotal Tokens: %d\n", tokens);
    printf("Total Lines: %d\n", lines);

    return 0;
}