%{
#include <stdio.h>

int yylex();
int yyerror(char *s);

int valid = 1;
%}

%token ID

%%
S : ID
  ;
%%

int main() {
    printf("Enter variable:\n");
    yyparse();

    if(valid)
        printf("Valid Variable\n");

    return 0;
}

int yyerror(char *s) {
    valid = 0;
    printf("Invalid Variable\n");
    return 0;
}
