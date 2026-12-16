#include <stdio.h>
/**
 * No em fa cap gracea
 */
#define SALT 10
#define COMETA 34
#define MAIN() int main() {const char *PROGRAM = "#include <stdio.h>%1$c/**%1$c * No em fa cap gracea%1$c */%1$c#define SALT 10%1$c#define COMETA 34%1$c#define MAIN() int main() {const char *PROGRAM = %2$c%3$s%2$c;FILE *f = fopen(%2$cGrace_kid.c%2$c, %2$cw%2$c); fprintf(f, PROGRAM, SALT, COMETA, PROGRAM); fclose(f);}%1$c%1$cMAIN()";FILE *f = fopen("Grace_kid.c", "w"); fprintf(f, PROGRAM, SALT, COMETA, PROGRAM); fclose(f);}

MAIN()