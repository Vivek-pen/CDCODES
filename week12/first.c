#include <stdio.h>
#include <ctype.h>

char productions[3][10] = {
    "E=E+T|T",
    "T=T*F|F",
    "F=(E)|i"
};

void FIRST(char c) {
    int i, j;

    // If terminal → print
    if(!isupper(c)) {
        printf("%c ", c);
        return;
    }

    for(i = 0; i < 3; i++) {
        if(productions[i][0] == c) {

            for(j = 2; productions[i][j] != '\0'; j++) {

                if(productions[i][j] == '|')
                    continue;

                // 🔴 FIX: skip left recursion
                if(productions[i][j] == c)
                    continue;

                if(!isupper(productions[i][j])) {
                    printf("%c ", productions[i][j]);
                }
                else {
                    FIRST(productions[i][j]);
                }
                break;
            }
        }
    }
}

int main() {
    char c;

    printf("Enter symbol: ");
    scanf(" %c", &c);

    printf("FIRST(%c) = { ", c);
    FIRST(c);
    printf("}\n");

    return 0;
}
