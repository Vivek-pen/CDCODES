%{
#include <stdio.h>
#include <string.h>
int yylex();
int yyerror(char *s);
%}

%token ID NUM
%left '+'
%left '*'
%%
E : E '+' T
  | T
  ;

T : T '*' F
  | F
  ;

F : '(' E ')'
  | ID
  ;
%%

int main(){
	printf("Enter Expression: \n");
	if(yyparse()==0){
		printf("Valid");
	}
	return 0;
}

int yyerror(char *s){
	printf("Invalid");
	return 1;
}
