%{
#include <stdio.h>

int lines = 0;
int words = 0;

%}
%option noyywrap

%%
\n	{ lines++; }
[ \t]+	{ /* ignore spaces */ }
[^ \t\n]+	{ words++; }
%%

int main(){
	printf("Enter text (Ctlr+D to stop:\n");
	yylex();
	
	printf("\nTotal lines = %d\n", lines);
	printf("Total words = %d\n", words);

	return 0;
}
