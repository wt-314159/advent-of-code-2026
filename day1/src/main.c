#include <stdio.h>
#include <stddef.h>
#include <stdlib.h>

int main() {
    printf("running day1\n");
    FILE *file = fopen("input.txt", "r");
    if (file == nullptr) {
        printf("failed to open file.\n");
        return EXIT_FAILURE;
    }

    printf("next\n");
    char line[4];
    while (fgets(line, sizeof(line), file)) {
        printf("%s", line);
    }
    return EXIT_SUCCESS;
}
