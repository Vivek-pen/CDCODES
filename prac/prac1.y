%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
int yyerror(char *s);
%}

%token NUM

%%
S : E	{ printf("%d\n",$1); }
  ;

E : E '+' E	{ $$ = $1+$3; }
  | E '-' E	{ $$ = $1-$3; }
  | E '*' E	{ $$ = $1*$3; }
  | E '/' E	{ $$ = $1/$3; }
  | '(' E ')'	{ $$ = $2; }
  | NUM		{ $$ = $1; }
  ;

%%

int main(){
	printf("Enter Expression: ");
	yyparse();
	return 0;
}

int yyerror(char *s){
	printf("Error");
	return 1;
}
