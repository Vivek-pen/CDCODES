%{
#include "y.tab.h"
#include <string.h>
%}

%option noyywrap

%%
[a-zA-Z]+   { yylval.str = strdup(yytext); return ID; }
"+"         { return '+'; }
[ \t\n]     { }
.           { }
%%
