%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
int yyerror(char *s);
%}

%token FOR ID NUM LT EQ INC LB RB SC

%%
S : FOR LB ASSIGN SC COND SC INCEXP RB
    { printf("Valid FOR loop syntax\n"); }
  ;

ASSIGN : ID EQ NUM ;
COND   : ID LT NUM ;
INCEXP : ID INC ;
%%

int main() {
    printf("Enter a FOR loop:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Invalid FOR loop syntax\n");
    return 0;
}

