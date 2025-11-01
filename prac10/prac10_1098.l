%{
#include "y.tab.h"
%}

%%
[a-z]      { return ID; }
[+\-*/]    { return yytext[0]; }
[\n]       { return 0; }
[ \t]      ;   
.          ;
%%




