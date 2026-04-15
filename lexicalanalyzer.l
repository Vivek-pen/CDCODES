%{
#include <stdio.h>
#include <string.h>
%}

%%
"int"|"float"|"return"|"main"|"char"	{ printf("Keyword: %s\n", yytext); }
"("|")"|"{"|"}"|"["|"]"|";"		{ printf("Special Character: %s\n",yytext); }
[0-9]+                  { printf("Number: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*  { printf("Identifier: %s\n",yytext); }
"+"|"-"|"*"|"/"|"="     { printf("Arithmetic Operator: %s\n", yytext); }
[ \t\n]+                { /* Ignore whitespace */ }
.                       { printf("Unknown: %s\n", yytext); }
%%

int main(){
printf("ENTER CODE:\n");
yylex();
return 0;
}

int yywrap(){
return 1;
}
