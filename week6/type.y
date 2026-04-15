%{
#include <stdio.h>
#include <string.h>

int yylex();
int yyerror(char *s);

// simple type check
char* type(char *x) {
    if(!strcmp(x,"a") || !strcmp(x,"b")) return "int";
    if(!strcmp(x,"c")) return "float";
    return "undef";
}
%}

%union {
    char* str;
}

%token <str> ID

%%

S : ID '+' ID {
        char *t1 = type($1);
        char *t2 = type($3);

        if(!strcmp(t1,"undef") || !strcmp(t2,"undef"))
            printf("Undefined\n");
        else if(!strcmp(t1,t2))
            printf("Compatible\n");
        else
            printf("Mismatch\n");
    }
  ;

%%

int main() {
    	printf("Enter Expression: \n");
	yyparse();
}

int yyerror(char *s) {
    printf("Invalid\n");
}
