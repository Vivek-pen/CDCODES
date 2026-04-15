#include <stdio.h>
#include <string.h>

char input[100];
int i = 0;

void S();
void L();
void Lprime();

void S() {
    if(input[i] == 'a') {
        i++;
    }
    else if(input[i] == '(') {
        i++;
        L();
        if(input[i] == ')')
            i++;
        else
            printf("Error: missing )\n");
    }
    else {
        printf("Error in S\n");
    }
}

void L() {
    S();
    Lprime();
}

void Lprime() {
    if(input[i] == ',') {
        i++;
        S();
        Lprime();
    }
}

int main() {
    printf("Enter string: ");
    scanf("%s", input);

    S();

    if(input[i] == '\0')
        printf("Accepted\n");
    else
        printf("Rejected\n");

    return 0;
}
