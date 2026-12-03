/* The recursive example from methodical instructions, with input validation. */
#include <stdio.h>
unsigned long long fibonacci(unsigned n) {
    if (n == 0) return 0;
    if (n == 1) return 1;
    return fibonacci(n-1) + fibonacci(n-2);
}
int main(void) {
    int n;
    printf("Enter the Fibonacci number (0-93): ");
    if (scanf("%d", &n) != 1 || n < 0 || n > 93) return 1;
    printf("F(%d) = %llu\n", n, fibonacci((unsigned)n));
    return 0;
}
