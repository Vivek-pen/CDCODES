#include <stdio.h>
#include <string.h>

#define MAX 50

struct symbol {
    char name[20];
    char type[10];
    char value[10];
};

struct symbol table[MAX];
int count = 0;

// Insert symbol
void insert() {
    printf("Enter variable name: ");
    scanf(" %s", table[count].name);

    printf("Enter data type: ");
    scanf(" %s", table[count].type);

    printf("Enter value: ");
    scanf(" %s", table[count].value);

    count++;
}

// Display symbol table
void display() {
    printf("\nSymbol Table:\n");
    printf("Name\tType\tValue\n");

    for(int i = 0; i < count; i++) {
        printf("%s\t%s\t%s\n",
            table[i].name,
            table[i].type,
            table[i].value);
    }
}

// Search symbol
void search() {
    char name[20];
    int found = 0;

    printf("Enter variable name to search: ");
    scanf("%s", name);

    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0) {
            printf("Found: %s %s %s\n",
                table[i].name,
                table[i].type,
                table[i].value);
            found = 1;
            break;
        }
    }

    if(!found)
        printf("Symbol not found!\n");
}

// Delete symbol
void deleteSymbol() {
    char name[20];

    printf("Enter variable name to delete: ");
    scanf("%s", name);

    for(int i = 0; i < count; i++) {
        if(strcmp(table[i].name, name) == 0) {
            for(int j = i; j < count - 1; j++) {
                table[j] = table[j + 1];
            }
            count--;
            printf("Deleted successfully\n");
            return;
        }
    }

    printf("Symbol not found!\n");
}

// Main menu
int main() {
    int choice;

    while(1) {
        printf("\n1.Insert\n2.Display\n3.Search\n4.Delete\n5.Exit\n");
        printf("Enter choice: ");
        scanf("%d", &choice);

        switch(choice) {
            case 1: insert(); break;
            case 2: display(); break;
            case 3: search(); break;
            case 4: deleteSymbol(); break;
            case 5: return 0;
            default: printf("Invalid choice\n");
        }
    }
}
