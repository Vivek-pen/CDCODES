%{
#include "y.tab.h"
%}

%%

[a-zA-Z]+    { return ID; }
[0-9]+       { return ID; }
[ \t\n]      ;
.            { return yytext[0]; }

%%

int yywrap() {
    return 1;
}
