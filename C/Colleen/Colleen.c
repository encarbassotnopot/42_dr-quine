#include <stdio.h>

/**
 * Té colleens la cosa.
 */
void print(const char *p) {
	printf(p, 10, 34, p);
}

int main() {
	/**
	 * Comentari 2.
	 */
	const char *PROGRAM = "#include <stdio.h>%1$c%1$c/**%1$c * Té colleens la cosa.%1$c */%1$cvoid print(const char *p) {%1$c	printf(p, 10, 34, p);%1$c}%1$c%1$cint main() {%1$c	/**%1$c	 * Comentari 2.%1$c	 */%1$c	const char *PROGRAM = %2$c%3$s%2$c;%1$c%1$c	print(PROGRAM);%1$c}%1$c";

	print(PROGRAM);
}
