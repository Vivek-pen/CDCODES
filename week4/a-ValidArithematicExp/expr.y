%{
#include <stdio.h>

int yylex();
int yyerror(char *s);

int valid = 1;
%}

%token NUM ID

%%
E : E '+' T
  | E '-' T
  | T
  ;

T : T '*' F
  | T '/' F
  | F
  ;

F : '(' E ')'
  | NUM
  | ID
  ;
%%

int main() {
    printf("Enter expression:\n");
    yyparse();

    if(valid)
        printf("Valid Expression\n");

    return 0;
}

int yyerror(char *s) {
    valid = 0;
    printf("Invalid Expression\n");
    return 0;
}
