#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main() {
	const char *PROGRAM = "#include <stdio.h>%1$c#include <stdlib.h>%1$c#include <string.h>%1$c%1$cint main() {%1$c	const char *PROGRAM = %2$c%4$s%2$c;%1$c%1$c	int i = %5$d;%1$c	if (strcmp(__BASE_FILE__, %2$cSully.c%2$c))%1$c		i--;%1$c	if (i < 0)%1$c		exit(0);%1$c	char buf[256];%1$c	snprintf(buf, 255, %2$cSully_%3$cd.c%2$c, i);%1$c	FILE *f = fopen(buf, %2$cw%2$c);%1$c	fprintf(f, PROGRAM, 10, 34, 37, PROGRAM, i);%1$c	fclose(f);%1$c	snprintf(buf, 255, %2$ccc -Wall -Wextra -Werror Sully_%3$cd.c -o Sully_%3$cd%2$c, i, i);%1$c	system(buf);%1$c	snprintf(buf, 255, %2$c./Sully_%3$cd%2$c, i);%1$c	system(buf);%1$c}%1$c";

	int i = 5;
	if (strcmp(__BASE_FILE__, "Sully.c"))
		i--;
	if (i < 0)
		exit(0);
	char buf[256];
	snprintf(buf, 255, "Sully_%d.c", i);
	FILE *f = fopen(buf, "w");
	fprintf(f, PROGRAM, 10, 34, 37, PROGRAM, i);
	fclose(f);
	snprintf(buf, 255, "cc -Wall -Wextra -Werror Sully_%d.c -o Sully_%d", i, i);
	system(buf);
	snprintf(buf, 255, "./Sully_%d", i);
	system(buf);
}
