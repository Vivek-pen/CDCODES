#include <stdio.h>
#include <ctype.h>
#include <string.h>

char keywords[10][10] = {
    "int", "float", "char", "if", "else",
    "while", "for", "return", "void", "break"
};

int isKeyword(char *str) {
    for(int i = 0; i < 10; i++) {
        if(strcmp(str, keywords[i]) == 0)
            return 1;
    }
    return 0;
}

int main() {
    char input[100], token[50];
    int i = 0, j = 0;

    printf("Enter a statement:\n");
    fgets(input, sizeof(input), stdin);

    while(input[i] != '\0') {

        // Skip spaces
        if(isspace(input[i])) {
            i++;
            continue;
        }

        // Identifier or Keyword
        if(isalpha(input[i])) {
            j = 0;
            while(isalnum(input[i])) {
                token[j++] = input[i++];
            }
            token[j] = '\0';

            if(isKeyword(token))
                printf("Keyword: %s\n", token);
            else
                printf("Identifier: %s\n", token);
        }

        // Number
        else if(isdigit(input[i])) {
            j = 0;
            while(isdigit(input[i])) {
                token[j++] = input[i++];
            }
            token[j] = '\0';
            printf("Number: %s\n", token);
        }

        // Operators
        else if(strchr("+-*/=%", input[i])) {
            printf("Operator: %c\n", input[i]);
            i++;
        }

        // Special symbols
        else if(strchr("(){};,", input[i])) {
            printf("Special Symbol: %c\n", input[i]);
            i++;
        }

        // Unknown characters
        else {
            printf("Unknown: %c\n", input[i]);
            i++;
        }
    }

    return 0;
}
