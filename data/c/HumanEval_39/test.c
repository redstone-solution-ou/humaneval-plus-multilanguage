#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = prime_fib(n);
    if (result != expected) {
        fprintf(stderr, "case %d: prime_fib(%lld) returned %lld, expected %lld\n",
                c, (long long)n, (long long)result, (long long)expected);
        exit(1);
    }
}

static void hep_chunk_0000(void) {
    test_check(0, 1LL, 2LL);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 2LL, 3LL);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 3LL, 5LL);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 4LL, 13LL);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 5LL, 89LL);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 6LL, 233LL);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 7LL, 1597LL);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 8LL, 28657LL);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 9LL, 514229LL);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 10LL, 433494437LL);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, 11LL, 2971215073LL);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 12LL, 99194853094755497LL);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    puts("OK");
    return 0;
}
