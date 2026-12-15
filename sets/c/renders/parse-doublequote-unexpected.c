#include <stdio.h>

char IFS[256] = " \t\n"; /* bash's startup IFS */
const char OPTIONS_SPEC[20] = "--branch=<newname> ";

int main(void) {
    fputs((char*)("OPTIONS_SPEC=[--branch=<newname> ]\n"), stdout);
    return 0;
}