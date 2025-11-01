%{
#include "y.tab.h"
%}

%%
"for"           { return FOR; }
"("             { return LB; }
")"             { return RB; }
";"             { return SC; }
"++"            { return INC; }
[a-zA-Z][a-zA-Z0-9]*   { return ID; }
[0-9]+          { return NUM; }
"<"             { return LT; }
"="             { return EQ; }
[ \t\n]         ;   /* ignore spaces */
.               ;
%%

int yywrap() { return 1; }

