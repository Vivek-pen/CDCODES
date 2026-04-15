%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
int yyerror(char *s);
%}

%token NUM
%left '+' '-'
%left '*' '/'
%%
E : E '+' E   { printf("= %d\n", $1 + $3); }
  | E '-' E   { printf("= %d\n", $1 - $3); }
  | E '*' E   { printf("= %d\n", $1 * $3); }
  | E '/' E   { printf("= %d\n", $1 / $3); }
  | NUM       { $$ = $1; }
  ;
%%

int main() {
    printf("Enter expression:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error\n");
	return 1;
}
