#include <stdio.h>
#include <stddef.h>
#include <stdlib.h>

int main() {
    printf("running main\n");
    FILE *file = fopen("input.txt", "r");
    if (file == nullptr) {
        printf("failed to open file.\n");
        return EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}
