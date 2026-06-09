%option noyywrap

%{
#include <stdio.h>
#include <stdlib.h>

int keyword_counter = 0;
int id_counter = 0;
int operator_counter = 0;
int number_counter = 0;
int string_counter = 0;
int lb_counter = 0;      // left bracket counter
int rb_counter = 0;      // right bracket counter
int lcb_counter = 0;     // left curly bracket counter
int rcb_counter = 0;     // right curly bracket counter
%}

digit [0-9]
letter [a-zA-Z]
identifier {letter}+({letter}|{digit})*
number {digit}+
whitespace [ \t\n]

%%

"int"           { keyword_counter++; printf("<keyword,%d>\t\tint\n", keyword_counter); }
"main"          { keyword_counter++; printf("<keyword,%d>\t\tmain\n", keyword_counter); }
"printf"        { keyword_counter++; printf("<keyword,%d>\t\tprintf\n", keyword_counter); }
"return"        { keyword_counter++; printf("<keyword,%d>\t\treturn\n", keyword_counter); }

{number}        { 
                    number_counter++;
                    int val = atoi(yytext);
                    printf("<number,%d>\t\t%s", number_counter, yytext);
                    if (val % 2 == 0) 
                        printf("\t--> EVEN\n"); 
                    else 
                        printf("\t--> ODD\n");
                }

{identifier}    { 
                    id_counter++; 
                    printf("<id,%d>\t\t\t%s\n", id_counter, yytext); 
                }

"="             { operator_counter++; printf("<operator,%d>\t\t=\n", operator_counter); }
"+"             { operator_counter++; printf("<operator,%d>\t\t+\n", operator_counter); }
"-"             { operator_counter++; printf("<operator,%d>\t\t-\n", operator_counter); }
"*"             { operator_counter++; printf("<operator,%d>\t\t*\n", operator_counter); }
"/"             { operator_counter++; printf("<operator,%d>\t\t/\n", operator_counter); }
"%"             { operator_counter++; printf("<operator,%d>\t\t%%\n", operator_counter); }
"=="            { operator_counter++; printf("<operator,%d>\t\t==\n", operator_counter); }
"<"             { operator_counter++; printf("<operator,%d>\t\t<\n", operator_counter); }
">"             { operator_counter++; printf("<operator,%d>\t\t>\n", operator_counter); }

"("             { lb_counter++; printf("<lb,%d>\t\t\t(\n", lb_counter); }
")"             { rb_counter++; printf("<rb,%d>\t\t\t)\n", rb_counter); }
"{"             { lcb_counter++; printf("<lcb,%d>\t\t\t{\n", lcb_counter); }
"}"             { rcb_counter++; printf("<rcb,%d>\t\t\t}\n", rcb_counter); }
";"             { printf("<semi,1>\t\t\t;\n"); }
","             { printf("<comma,1>\t\t\t,\n"); }

\"[^\"]*\"      { string_counter++; printf("<string,%d>\t\t%s\n", string_counter, yytext); }

{whitespace}    { /* ignore whitespace */ }

.               { printf("UNKNOWN: %s\n", yytext); }

%%

int main() {
    printf("LEXICAL ANALYSIS OUTPUT\n");
    printf("SUM OF TWO NUMBERS PROGRAM\n");
    printf("===========================================\n\n");
    printf("TOKEN\t\t\tLEXEME\n");
    printf("-------------------------------------------\n");
    yylex();
    printf("\n=== Analysis Complete ===\n");
    return 0;
}