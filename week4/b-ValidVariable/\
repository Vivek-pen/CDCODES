%{
#include "y.tab.h"
%}

%option noyywrap

%%
[a-zA-Z][a-zA-Z0-9]*   { return ID; }
\n                     { return 0; }
.                      { return yytext[0]; }
%%
