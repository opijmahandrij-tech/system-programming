/* Andrii Opimakh, KI-251, no. 21. Recursive Fibonacci with a cache. */
#include <stdio.h>
static unsigned long long cache[94];
static unsigned char ready[94];
unsigned long long fibonacci(unsigned n) {
    if (n < 2) return n;
    if (ready[n]) return cache[n];
    cache[n] = fibonacci(n - 1) + fibonacci(n - 2);
    ready[n] = 1;
    return cache[n];
}
int main(void) {
    int n;
    printf("Enter the Fibonacci number (0-93): ");
    if (scanf("%d", &n) != 1 || n < 0 || n > 93) {
        puts("Please enter an integer between 0 and 93.");
        return 1;
    }
    printf("F(%d) = %llu\n", n, fibonacci((unsigned)n));
    return 0;
}
