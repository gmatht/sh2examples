#include <stdio.h>

char IFS[256] = " \t\n"; /* bash's startup IFS */
const char s[10] = "abcdefghi";

int main(void) {
    printf("sub=%s\n", "cde");
    return 0;
}