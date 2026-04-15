%{
#include "y.tab.h"
%}

%option noyywrap

%%
[0-9]+              { return NUM; }
[a-zA-Z][a-zA-Z0-9]* { return ID; }   
[+\-*/()]           { return yytext[0]; }
[ \t\n]             { }
.                   { }
%%
