%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%token NUMBER
%left '+' '-'
%left '*' '/'
%left '(' ')'

%%
input:
      /* empty */
    | input line
    ;

line:
      '\n'
    | expr '\n'     { printf("= %d\n", $1); }
    | error '\n'    { yyerror("Invalid expression. Try again."); yyclearin; yyerrok; }
    ;

expr:
      NUMBER
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { 
                            if ($3 == 0) {
                                yyerror("Division by zero!");
                                $$ = 0;
                            } else $$ = $1 / $3;
                         }
    | '(' expr ')'       { $$ = $2; }
    ;
%%

int main(void) {
    printf("Simple Desk Calculator\n");
    printf("Enter expressions (e.g., 3+4*2, (5+2)*3)\n");
    printf("Press Ctrl+C to quit.\n\n");
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

