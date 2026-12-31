#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <inttypes.h>

static void test_print_array(const int64_t *a, size_t len)
{
    if (a == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, int64_t n, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = f(n, &len);
    bool ok = len == expected_len && (len == 0 || result != NULL);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: f(%" PRId64 ") returned ", c, n);
        test_print_array(result, len);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, 5LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL}, 5);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, 7LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL}, 7);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, 1LL, (int64_t[]){1LL}, 1);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, 3LL, (int64_t[]){1LL, 2LL, 6LL}, 3);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, 0LL, (int64_t[]){0}, 0);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, 2LL, (int64_t[]){1LL, 2LL}, 2);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, 4LL, (int64_t[]){1LL, 2LL, 6LL, 24LL}, 4);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, 6LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL}, 6);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, 8LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL}, 8);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, 10LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL}, 10);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, 15LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL}, 15);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, 20LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL, 2432902008176640000LL}, 20);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, 12LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL}, 12);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, 11LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL}, 11);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, 9LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL}, 9);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, 19LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL}, 19);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, 13LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL}, 13);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, 18LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL}, 18);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, 21LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL, 6402373705728000LL, 190LL, 2432902008176640000LL, 231LL}, 21);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, 16LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL}, 16);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, 17LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL, 120LL, 20922789888000LL, 153LL}, 17);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, 14LL, (int64_t[]){1LL, 2LL, 6LL, 24LL, 15LL, 720LL, 28LL, 40320LL, 45LL, 3628800LL, 66LL, 479001600LL, 91LL, 87178291200LL}, 14);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    puts("OK");
    return 0;
}
