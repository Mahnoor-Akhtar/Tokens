%option noyywrap

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int keyword_counter = 0;
int id_counter = 0;
int operator_counter = 0;
int number_counter = 0;
int string_counter = 0;
int char_counter = 0;
int lb_counter = 0;      // left bracket counter
int rb_counter = 0;      // right bracket counter
int lcb_counter = 0;     // left curly bracket counter
int rcb_counter = 0;     // right curly bracket counter
int lsqb_counter = 0;    // left square bracket counter
int rsqb_counter = 0;    // right square bracket counter
int preprocessor_counter = 0;
int namespace_counter = 0;
int line_num = 1;
%}

digit [0-9]
letter [a-zA-Z]
identifier {letter}+({letter}|{digit})*
number {digit}+
floatnumber {digit}+\.{digit}+
whitespace [ \t]
newline \n

%%

"#include"      { preprocessor_counter++; printf("<preprocessor,%d>\t#include\n", preprocessor_counter); }
"using"         { keyword_counter++; printf("<keyword,%d>\t\tusing\n", keyword_counter); }
"namespace"     { keyword_counter++; printf("<keyword,%d>\t\tnamespace\n", keyword_counter); }
"std"           { namespace_counter++; printf("<namespace,%d>\t\tstd\n", namespace_counter); }
"cout"          { keyword_counter++; printf("<keyword,%d>\t\tcout\n", keyword_counter); }
"cin"           { keyword_counter++; printf("<keyword,%d>\t\tcin\n", keyword_counter); }
"endl"          { keyword_counter++; printf("<keyword,%d>\t\tendl\n", keyword_counter); }

"int"           { keyword_counter++; printf("<keyword,%d>\t\tint\n", keyword_counter); }
"float"         { keyword_counter++; printf("<keyword,%d>\t\tfloat\n", keyword_counter); }
"double"        { keyword_counter++; printf("<keyword,%d>\t\tdouble\n", keyword_counter); }
"char"          { keyword_counter++; printf("<keyword,%d>\t\tchar\n", keyword_counter); }
"void"          { keyword_counter++; printf("<keyword,%d>\t\tvoid\n", keyword_counter); }
"bool"          { keyword_counter++; printf("<keyword,%d>\t\tbool\n", keyword_counter); }
"string"        { keyword_counter++; printf("<keyword,%d>\t\tstring\n", keyword_counter); }
"main"          { keyword_counter++; printf("<keyword,%d>\t\tmain\n", keyword_counter); }
"return"        { keyword_counter++; printf("<keyword,%d>\t\treturn\n", keyword_counter); }
"if"            { keyword_counter++; printf("<keyword,%d>\t\tif\n", keyword_counter); }
"else"          { keyword_counter++; printf("<keyword,%d>\t\telse\n", keyword_counter); }
"while"         { keyword_counter++; printf("<keyword,%d>\t\twhile\n", keyword_counter); }
"for"           { keyword_counter++; printf("<keyword,%d>\t\tfor\n", keyword_counter); }
"do"            { keyword_counter++; printf("<keyword,%d>\t\tdo\n", keyword_counter); }
"switch"        { keyword_counter++; printf("<keyword,%d>\t\tswitch\n", keyword_counter); }
"case"          { keyword_counter++; printf("<keyword,%d>\t\tcase\n", keyword_counter); }
"break"         { keyword_counter++; printf("<keyword,%d>\t\tbreak\n", keyword_counter); }
"continue"      { keyword_counter++; printf("<keyword,%d>\t\tcontinue\n", keyword_counter); }
"default"       { keyword_counter++; printf("<keyword,%d>\t\tdefault\n", keyword_counter); }
"true"          { keyword_counter++; printf("<keyword,%d>\t\ttrue\n", keyword_counter); }
"false"         { keyword_counter++; printf("<keyword,%d>\t\tfalse\n", keyword_counter); }

{number}        { 
                    number_counter++;
                    int val = atoi(yytext);
                    printf("<number,%d>\t\t%s\t--> INTEGER", number_counter, yytext);
                    if (val % 2 == 0) 
                        printf(" (EVEN)"); 
                    else 
                        printf(" (ODD)");
                    if (val > 0) printf(" POSITIVE");
                    else if (val < 0) printf(" NEGATIVE");
                    else printf(" ZERO");
                    printf("\n");
                }

{floatnumber}   { 
                    number_counter++;
                    float val = atof(yytext);
                    printf("<number,%d>\t\t%s\t--> FLOAT", number_counter, yytext);
                    if (val > 0) printf(" (POSITIVE)");
                    else if (val < 0) printf(" (NEGATIVE)");
                    else printf(" (ZERO)");
                    printf("\n");
                }

{identifier}    { 
                    id_counter++; 
                    printf("<id,%d>\t\t\t%s\n", id_counter, yytext); 
                }

"="             { operator_counter++; printf("<operator,%d>\t\t= (ASSIGNMENT)\n", operator_counter); }
"+"             { operator_counter++; printf("<operator,%d>\t\t+ (ADDITION)\n", operator_counter); }
"-"             { operator_counter++; printf("<operator,%d>\t\t- (SUBTRACTION)\n", operator_counter); }
"*"             { operator_counter++; printf("<operator,%d>\t\t* (MULTIPLICATION)\n", operator_counter); }
"/"             { operator_counter++; printf("<operator,%d>\t\t/ (DIVISION)\n", operator_counter); }
"%"             { operator_counter++; printf("<operator,%d>\t\t%% (MODULUS)\n", operator_counter); }
"++"            { operator_counter++; printf("<operator,%d>\t\t++ (INCREMENT)\n", operator_counter); }
"--"            { operator_counter++; printf("<operator,%d>\t\t-- (DECREMENT)\n", operator_counter); }
"+="            { operator_counter++; printf("<operator,%d>\t\t+= (ADD ASSIGN)\n", operator_counter); }
"-="            { operator_counter++; printf("<operator,%d>\t\t-= (SUBTRACT ASSIGN)\n", operator_counter); }
"*="            { operator_counter++; printf("<operator,%d>\t\t*= (MULTIPLY ASSIGN)\n", operator_counter); }
"/="            { operator_counter++; printf("<operator,%d>\t\t/= (DIVIDE ASSIGN)\n", operator_counter); }
"=="            { operator_counter++; printf("<operator,%d>\t\t== (EQUAL TO)\n", operator_counter); }
"!="            { operator_counter++; printf("<operator,%d>\t\t!= (NOT EQUAL)\n", operator_counter); }
"<"             { operator_counter++; printf("<operator,%d>\t\t< (LESS THAN)\n", operator_counter); }
">"             { operator_counter++; printf("<operator,%d>\t\t> (GREATER THAN)\n", operator_counter); }
"<="            { operator_counter++; printf("<operator,%d>\t\t<= (LESS EQUAL)\n", operator_counter); }
">="            { operator_counter++; printf("<operator,%d>\t\t>= (GREATER EQUAL)\n", operator_counter); }
"&&"            { operator_counter++; printf("<operator,%d>\t\t&& (LOGICAL AND)\n", operator_counter); }
"||"            { operator_counter++; printf("<operator,%d>\t\t|| (LOGICAL OR)\n", operator_counter); }
"!"             { operator_counter++; printf("<operator,%d>\t\t! (LOGICAL NOT)\n", operator_counter); }
"<<"            { operator_counter++; printf("<operator,%d>\t\t<< (INSERTION)\n", operator_counter); }
">>"            { operator_counter++; printf("<operator,%d>\t\t>> (EXTRACTION)\n", operator_counter); }
"::"            { operator_counter++; printf("<operator,%d>\t\t:: (SCOPE RESOLUTION)\n", operator_counter); }

"("             { lb_counter++; printf("<lb,%d>\t\t\t(\n", lb_counter); }
")"             { rb_counter++; printf("<rb,%d>\t\t\t)\n", rb_counter); }
"{"             { lcb_counter++; printf("<lcb,%d>\t\t\t{\n", lcb_counter); }
"}"             { rcb_counter++; printf("<rcb,%d>\t\t\t}\n", rcb_counter); }
"["             { lsqb_counter++; printf("<lsqb,%d>\t\t\t[\n", lsqb_counter); }
"]"             { rsqb_counter++; printf("<rsqb,%d>\t\t\t]\n", rsqb_counter); }
";"             { printf("<semi,1>\t\t\t;\n"); }
","             { printf("<comma,1>\t\t\t,\n"); }
"&"             { printf("<amp,1>\t\t\t&\n"); }
"."             { printf("<dot,1>\t\t\t.\n"); }
":"             { printf("<colon,1>\t\t\t:\n"); }

\'.\'           { char_counter++; printf("<char,%d>\t\t\t%s (CHARACTER)\n", char_counter, yytext); }
\"[^\"]*\"      { string_counter++; printf("<string,%d>\t\t%s\n", string_counter, yytext); }

{whitespace}    { /* ignore whitespace */ }
{newline}       { line_num++; /* ignore newline */ }

"//".*          { /* ignore single line comments */ }

"/*"            { 
                    int c;
                    while ((c = input()) != EOF) {
                        if (c == '*' && (c = input()) == '/')
                            break;
                        if (c == '\n')
                            line_num++;
                    }
                }

.               { printf("Line %d - UNKNOWN: %s (ASCII: %d)\n", line_num, yytext, yytext[0]); }

%%

int main() {
    printf("============================================\n");
    printf("    C++ FIBONACCI PROGRAM - LEXICAL ANALYSIS\n");
    printf("============================================\n\n");
    printf("TOKEN\t\t\t\tLEXEME\n");
    printf("--------------------------------------------\n");
    
    yylex();
    
    printf("\n=== SUMMARY ===\n");
    printf("Preprocessor Directives: %d\n", preprocessor_counter);
    printf("Keywords: %d\n", keyword_counter);
    printf("Identifiers: %d\n", id_counter);
    printf("Operators: %d\n", operator_counter);
    printf("Numbers: %d\n", number_counter);
    printf("Strings: %d\n", string_counter);
    printf("Characters: %d\n", char_counter);
    printf("Namespace (std): %d\n", namespace_counter);
    printf("Parentheses: %d left, %d right\n", lb_counter, rb_counter);
    printf("Curly Braces: %d left, %d right\n", lcb_counter, rcb_counter);
    printf("Square Brackets: %d left, %d right\n", lsqb_counter, rsqb_counter);
    printf("============================================\n");
    
    return 0;
}