#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *numbers, size_t numbers_len, int64_t delimiter,
                       const int64_t *expected, size_t expected_len)
{
    size_t result_len = 0;
    int64_t *result = intersperse(numbers, numbers_len, delimiter, &result_len);

    if (result == NULL && result_len > 0) {
        fprintf(stderr, "case %d: got NULL with length %zu, expected ", c, result_len);
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = result_len == expected_len;
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_len > expected_len) {
            /* The reported length may be wrong: print only a safe summary. */
            fprintf(stderr, "an array of length %zu", result_len);
        } else {
            test_print_array(result, result_len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, " (length %zu)\n", expected_len);
        exit(1);
    }

    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, (int64_t[]){0}, 0, 7LL, (int64_t[]){0}, 0);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, (int64_t[]){5LL, 6LL, 3LL, 2LL}, 4, 8LL, (int64_t[]){5LL, 8LL, 6LL, 8LL, 3LL, 8LL, 2LL}, 7);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, (int64_t[]){2LL, 2LL, 2LL}, 3, 2LL, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL}, 5);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, (int64_t[]){1LL, 2LL, 3LL}, 3, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, 3LL}, 5);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, (int64_t[]){2LL, 4LL, 6LL, 8LL}, 4, 1LL, (int64_t[]){2LL, 1LL, 4LL, 1LL, 6LL, 1LL, 8LL}, 7);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, (int64_t[]){9LL, 9LL, 9LL, 9LL, 9LL, 9LL}, 6, 7LL, (int64_t[]){9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL}, 11);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, (int64_t[]){10LL}, 1, 5LL, (int64_t[]){10LL}, 1);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, (int64_t[]){5LL, 7LL}, 2, 2LL, (int64_t[]){5LL, 2LL, 7LL}, 3);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, (int64_t[]){1LL, 3LL, 5LL, 7LL}, 4, 4LL, (int64_t[]){1LL, 4LL, 3LL, 4LL, 5LL, 4LL, 7LL}, 7);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, (int64_t[]){2LL, 3LL}, 2, 1LL, (int64_t[]){2LL, 1LL, 3LL}, 3);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, (int64_t[]){5LL, 10LL, 15LL}, 3, 0LL, (int64_t[]){5LL, 0LL, 10LL, 0LL, 15LL}, 5);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, (int64_t[]){0LL, 0LL, 0LL}, 3, 7LL, (int64_t[]){0LL, 7LL, 0LL, 7LL, 0LL}, 5);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, (int64_t[]){1LL, 9LL, 5LL, 6LL}, 4, 3LL, (int64_t[]){1LL, 3LL, 9LL, 3LL, 5LL, 3LL, 6LL}, 7);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, (int64_t[]){2LL, 3LL}, 2, 0LL, (int64_t[]){2LL, 0LL, 3LL}, 3);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, (int64_t[]){0LL, 0LL, 0LL}, 3, 8LL, (int64_t[]){0LL, 8LL, 0LL, 8LL, 0LL}, 5);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, (int64_t[]){1LL, 2LL, 3LL, 2LL}, 4, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, 3LL, 0LL, 2LL}, 7);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, (int64_t[]){7LL}, 1, 2LL, (int64_t[]){7LL}, 1);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, (int64_t[]){3LL}, 1, 1LL, (int64_t[]){3LL}, 1);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, (int64_t[]){5LL, 7LL}, 2, 3LL, (int64_t[]){5LL, 3LL, 7LL}, 3);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, (int64_t[]){5LL, 7LL}, 2, 5LL, (int64_t[]){5LL, 5LL, 7LL}, 3);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, (int64_t[]){0}, 0, 2LL, (int64_t[]){0}, 0);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, (int64_t[]){9LL, 9LL, 9LL, 9LL, 9LL, 9LL, 9LL}, 7, 7LL, (int64_t[]){9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL, 7LL, 9LL}, 13);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, (int64_t[]){5LL, 7LL}, 2, 15LL, (int64_t[]){5LL, 15LL, 7LL}, 3);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, (int64_t[]){3LL}, 1, 0LL, (int64_t[]){3LL}, 1);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(24, (int64_t[]){1LL, 9LL, 5LL, 6LL, 5LL}, 5, 3LL, (int64_t[]){1LL, 3LL, 9LL, 3LL, 5LL, 3LL, 6LL, 3LL, 5LL}, 9);
    printf("ok 24 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, (int64_t[]){2LL, 2LL}, 2, 1LL, (int64_t[]){2LL, 1LL, 2LL}, 3);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, (int64_t[]){0LL, 0LL, 0LL, -1LL}, 4, 7LL, (int64_t[]){0LL, 7LL, 0LL, 7LL, 0LL, 7LL, -1LL}, 7);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, (int64_t[]){7LL, 9LL}, 2, 15LL, (int64_t[]){7LL, 15LL, 9LL}, 3);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, (int64_t[]){2LL, 3LL, 2LL, -46LL}, 4, 0LL, (int64_t[]){2LL, 0LL, 3LL, 0LL, 2LL, 0LL, -46LL}, 7);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(29, (int64_t[]){0}, 0, 1LL, (int64_t[]){0}, 0);
    printf("ok 29 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, (int64_t[]){3LL}, 1, 7LL, (int64_t[]){3LL}, 1);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, (int64_t[]){1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 6, 0LL, (int64_t[]){1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 1LL}, 11);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, (int64_t[]){-2LL, 5LL, 10LL, -5LL, 2LL}, 5, -8LL, (int64_t[]){-2LL, -8LL, 5LL, -8LL, 10LL, -8LL, -5LL, -8LL, 2LL}, 9);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, (int64_t[]){3LL, 6LL, 2LL, 5LL, 1LL, 9LL}, 6, 0LL, (int64_t[]){3LL, 0LL, 6LL, 0LL, 2LL, 0LL, 5LL, 0LL, 1LL, 0LL, 9LL}, 11);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, (int64_t[]){7LL, 3LL, 6LL, 8LL, 4LL, 2LL, 1LL}, 7, -1LL, (int64_t[]){7LL, -1LL, 3LL, -1LL, 6LL, -1LL, 8LL, -1LL, 4LL, -1LL, 2LL, -1LL, 1LL}, 13);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, (int64_t[]){4LL, 1LL, 2LL, 3LL}, 4, 4LL, (int64_t[]){4LL, 4LL, 1LL, 4LL, 2LL, 4LL, 3LL}, 7);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4, 4LL, (int64_t[]){1LL, 4LL, 2LL, 4LL, 3LL, 4LL, 4LL}, 7);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, (int64_t[]){4LL}, 1, 4LL, (int64_t[]){4LL}, 1);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, (int64_t[]){-1LL, -2LL, -3LL}, 3, -4LL, (int64_t[]){-1LL, -4LL, -2LL, -4LL, -3LL}, 5);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4, 10000LL, (int64_t[]){1LL, 10000LL, 2LL, 10000LL, 3LL, 10000LL, 4LL}, 7);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, (int64_t[]){0}, 0, 8LL, (int64_t[]){0}, 0);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, (int64_t[]){3LL, 4LL}, 2, 10000LL, (int64_t[]){3LL, 10000LL, 4LL}, 3);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, (int64_t[]){3LL, 4LL}, 2, -8LL, (int64_t[]){3LL, -8LL, 4LL}, 3);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, (int64_t[]){3LL, 6LL, 2LL, 5LL, 1LL, 9LL}, 6, 1LL, (int64_t[]){3LL, 1LL, 6LL, 1LL, 2LL, 1LL, 5LL, 1LL, 1LL, 1LL, 9LL}, 11);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, (int64_t[]){-2LL, 5LL, 10LL, -5LL, 2LL}, 5, -7LL, (int64_t[]){-2LL, -7LL, 5LL, -7LL, 10LL, -7LL, -5LL, -7LL, 2LL}, 9);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, (int64_t[]){3LL, 6LL, 2LL, 3LL, 5LL, 1LL}, 6, -1LL, (int64_t[]){3LL, -1LL, 6LL, -1LL, 2LL, -1LL, 3LL, -1LL, 5LL, -1LL, 1LL}, 11);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, (int64_t[]){1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 6, -5LL, (int64_t[]){1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL}, 11);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, (int64_t[]){4LL}, 1, -5LL, (int64_t[]){4LL}, 1);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, (int64_t[]){1LL, 3LL, 4LL}, 3, 10000LL, (int64_t[]){1LL, 10000LL, 3LL, 10000LL, 4LL}, 5);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, (int64_t[]){2LL, 3LL, 4LL}, 3, 10000LL, (int64_t[]){2LL, 10000LL, 3LL, 10000LL, 4LL}, 5);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(50, (int64_t[]){-2LL, 3LL, 4LL}, 3, -8LL, (int64_t[]){-2LL, -8LL, 3LL, -8LL, 4LL}, 5);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, (int64_t[]){-2LL, 5LL, 10LL, -5LL, 2LL, 5LL}, 6, 5LL, (int64_t[]){-2LL, 5LL, 5LL, 5LL, 10LL, 5LL, -5LL, 5LL, 2LL, 5LL, 5LL}, 11);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(52, (int64_t[]){4LL, 4LL}, 2, -5LL, (int64_t[]){4LL, -5LL, 4LL}, 3);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, (int64_t[]){1LL, 3LL, 4LL, 1LL}, 4, 6LL, (int64_t[]){1LL, 6LL, 3LL, 6LL, 4LL, 6LL, 1LL}, 7);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4, 6LL, (int64_t[]){1LL, 6LL, 2LL, 6LL, 3LL, 6LL, 4LL}, 7);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, (int64_t[]){3LL, 6LL, 5LL, 1LL, 9LL}, 5, 0LL, (int64_t[]){3LL, 0LL, 6LL, 0LL, 5LL, 0LL, 1LL, 0LL, 9LL}, 9);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, (int64_t[]){-2LL, 2LL, 5LL, 10LL, -5LL, 2LL}, 6, -7LL, (int64_t[]){-2LL, -7LL, 2LL, -7LL, 5LL, -7LL, 10LL, -7LL, -5LL, -7LL, 2LL}, 11);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 7, -5LL, (int64_t[]){7LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL}, 13);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, (int64_t[]){3LL, 7LL, 5LL, 1LL, 9LL}, 5, 9LL, (int64_t[]){3LL, 9LL, 7LL, 9LL, 5LL, 9LL, 1LL, 9LL, 9LL}, 9);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4, 9LL, (int64_t[]){1LL, 9LL, 2LL, 9LL, 3LL, 9LL, 4LL}, 7);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, (int64_t[]){3LL, 2LL, 4LL}, 3, -8LL, (int64_t[]){3LL, -8LL, 2LL, -8LL, 4LL}, 5);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, (int64_t[]){2LL, 3LL, 4LL}, 3, 5LL, (int64_t[]){2LL, 5LL, 3LL, 5LL, 4LL}, 5);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 6, -5LL, (int64_t[]){7LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL}, 11);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, (int64_t[]){3LL, 7LL, 5LL, 6LL, 1LL, 9LL}, 6, 9LL, (int64_t[]){3LL, 9LL, 7LL, 9LL, 5LL, 9LL, 6LL, 9LL, 1LL, 9LL, 9LL}, 11);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, (int64_t[]){2LL, 3LL, 4LL}, 3, 10001LL, (int64_t[]){2LL, 10001LL, 3LL, 10001LL, 4LL}, 5);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, (int64_t[]){-2LL, 2LL, 4LL, 4LL}, 4, -8LL, (int64_t[]){-2LL, -8LL, 2LL, -8LL, 4LL, -8LL, 4LL}, 7);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, (int64_t[]){4LL, 4LL}, 2, -4LL, (int64_t[]){4LL, -4LL, 4LL}, 3);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 7, -3LL, (int64_t[]){7LL, -3LL, 1LL, -3LL, 1LL, -3LL, 1LL, -3LL, 1LL, -3LL, 1LL, -3LL, 1LL}, 13);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, (int64_t[]){3LL, 3LL, 4LL}, 3, 5LL, (int64_t[]){3LL, 5LL, 3LL, 5LL, 4LL}, 5);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, (int64_t[]){3LL, 7LL, 2LL, 1LL, 9LL}, 5, 1LL, (int64_t[]){3LL, 1LL, 7LL, 1LL, 2LL, 1LL, 1LL, 1LL, 9LL}, 9);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, (int64_t[]){6LL, 3LL, 7LL, 5LL, 1LL, 9LL, 3LL}, 7, 7LL, (int64_t[]){6LL, 7LL, 3LL, 7LL, 7LL, 7LL, 5LL, 7LL, 1LL, 7LL, 9LL, 7LL, 3LL}, 13);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, (int64_t[]){1LL, 2LL, 3LL, 4LL}, 4, 9999LL, (int64_t[]){1LL, 9999LL, 2LL, 9999LL, 3LL, 9999LL, 4LL}, 7);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, (int64_t[]){3LL, 7LL, 5LL, 7LL, 9LL}, 5, 9LL, (int64_t[]){3LL, 9LL, 7LL, 9LL, 5LL, 9LL, 7LL, 9LL, 9LL}, 9);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, (int64_t[]){6LL, 3LL, 7LL, 7LL, 1LL, 9LL, 3LL}, 7, 7LL, (int64_t[]){6LL, 7LL, 3LL, 7LL, 7LL, 7LL, 7LL, 7LL, 1LL, 7LL, 9LL, 7LL, 3LL}, 13);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, (int64_t[]){0}, 0, -5LL, (int64_t[]){0}, 0);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, (int64_t[]){1LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 7, 10000LL, (int64_t[]){1LL, 10000LL, 1LL, 10000LL, 1LL, 10000LL, 1LL, 10000LL, 1LL, 10000LL, 1LL, 10000LL, 1LL}, 13);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, (int64_t[]){3LL, -4LL, 6LL, 5LL, 1LL, 9LL}, 6, 1LL, (int64_t[]){3LL, 1LL, -4LL, 1LL, 6LL, 1LL, 5LL, 1LL, 1LL, 1LL, 9LL}, 11);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, (int64_t[]){7LL, 3LL, 6LL, 8LL, 4LL, 2LL, 1LL}, 7, 10LL, (int64_t[]){7LL, 10LL, 3LL, 10LL, 6LL, 10LL, 8LL, 10LL, 4LL, 10LL, 2LL, 10LL, 1LL}, 13);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, (int64_t[]){-2LL, 7LL, 2LL, 1LL, 9LL}, 5, 2LL, (int64_t[]){-2LL, 2LL, 7LL, 2LL, 2LL, 2LL, 1LL, 2LL, 9LL}, 9);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, (int64_t[]){5LL, 15LL, 63LL, 2LL, -2LL, 5LL, 9LL, 100LL, 5LL, -9LL}, 10, 8LL, (int64_t[]){5LL, 8LL, 15LL, 8LL, 63LL, 8LL, 2LL, 8LL, -2LL, 8LL, 5LL, 8LL, 9LL, 8LL, 100LL, 8LL, 5LL, 8LL, -9LL}, 19);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, (int64_t[]){1LL, 2LL, 4LL, 4LL}, 4, 6LL, (int64_t[]){1LL, 6LL, 2LL, 6LL, 4LL, 6LL, 4LL}, 7);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, (int64_t[]){3LL, 4LL}, 2, -5LL, (int64_t[]){3LL, -5LL, 4LL}, 3);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, (int64_t[]){3LL, 6LL, 5LL, 1LL, 9LL, 6LL, 1LL}, 7, 0LL, (int64_t[]){3LL, 0LL, 6LL, 0LL, 5LL, 0LL, 1LL, 0LL, 9LL, 0LL, 6LL, 0LL, 1LL}, 13);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 1LL, 7LL}, 7, -5LL, (int64_t[]){7LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 1LL, -5LL, 7LL}, 13);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, (int64_t[]){1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 6, -6LL, (int64_t[]){1LL, -6LL, 1LL, -6LL, 1LL, -6LL, 1LL, -6LL, 1LL, -6LL, 1LL}, 11);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 1LL, 1LL}, 7, -4LL, (int64_t[]){7LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL}, 13);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, (int64_t[]){-2LL, 7LL, 2LL, 1LL, -1LL}, 5, 2LL, (int64_t[]){-2LL, 2LL, 7LL, 2LL, 2LL, 2LL, 1LL, 2LL, -1LL}, 9);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, (int64_t[]){3LL, 6LL, 5LL, 1LL, 9LL, 6LL, 1LL}, 7, 10001LL, (int64_t[]){3LL, 10001LL, 6LL, 10001LL, 5LL, 10001LL, 1LL, 10001LL, 9LL, 10001LL, 6LL, 10001LL, 1LL}, 13);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, (int64_t[]){-4LL, -4LL, 6LL, 5LL, 1LL, 9LL}, 6, 1LL, (int64_t[]){-4LL, 1LL, -4LL, 1LL, 6LL, 1LL, 5LL, 1LL, 1LL, 1LL, 9LL}, 11);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, (int64_t[]){-6LL, 4LL}, 2, 4LL, (int64_t[]){-6LL, 4LL, 4LL}, 3);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, (int64_t[]){-4LL, -4LL, 6LL, 5LL, 1LL, 9LL}, 6, 2LL, (int64_t[]){-4LL, 2LL, -4LL, 2LL, 6LL, 2LL, 5LL, 2LL, 1LL, 2LL, 9LL}, 11);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(91, (int64_t[]){3LL, 63LL, 3LL}, 3, 10000LL, (int64_t[]){3LL, 10000LL, 63LL, 10000LL, 3LL}, 5);
    printf("ok 91 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, (int64_t[]){3LL, 63LL, 3LL, 3LL}, 4, 10000LL, (int64_t[]){3LL, 10000LL, 63LL, 10000LL, 3LL, 10000LL, 3LL}, 7);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, (int64_t[]){4LL}, 1, 63LL, (int64_t[]){4LL}, 1);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, (int64_t[]){3LL, 6LL, 5LL, 1LL, 9LL, 1LL}, 6, 0LL, (int64_t[]){3LL, 0LL, 6LL, 0LL, 5LL, 0LL, 1LL, 0LL, 9LL, 0LL, 1LL}, 11);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, (int64_t[]){4LL, 1LL, 2LL, 3LL, 2LL}, 5, 2LL, (int64_t[]){4LL, 2LL, 1LL, 2LL, 2LL, 2LL, 3LL, 2LL, 2LL}, 9);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, (int64_t[]){-2LL, 2LL, 4LL, 4LL}, 4, -7LL, (int64_t[]){-2LL, -7LL, 2LL, -7LL, 4LL, -7LL, 4LL}, 7);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, (int64_t[]){7LL, 3LL, 6LL, 8LL, 4LL, 2LL, 2LL}, 7, 10LL, (int64_t[]){7LL, 10LL, 3LL, 10LL, 6LL, 10LL, 8LL, 10LL, 4LL, 10LL, 2LL, 10LL, 2LL}, 13);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, (int64_t[]){5LL, 15LL, 63LL, 2LL, -2LL, 5LL, 9LL, 100LL, 5LL, -9LL, 100LL}, 11, 8LL, (int64_t[]){5LL, 8LL, 15LL, 8LL, 63LL, 8LL, 2LL, 8LL, -2LL, 8LL, 5LL, 8LL, 9LL, 8LL, 100LL, 8LL, 5LL, 8LL, -9LL, 8LL, 100LL}, 21);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, (int64_t[]){15LL, 63LL, 2LL, -2LL, 5LL, -93LL, 100LL, 5LL, -9LL}, 9, 9LL, (int64_t[]){15LL, 9LL, 63LL, 9LL, 2LL, 9LL, -2LL, 9LL, 5LL, 9LL, -93LL, 9LL, 100LL, 9LL, 5LL, 9LL, -9LL}, 17);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(100, (int64_t[]){7LL, 1LL, 1LL, 1LL, 1LL, 2LL}, 6, -4LL, (int64_t[]){7LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL, -4LL, 1LL, -4LL, 2LL}, 11);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, (int64_t[]){4LL, 4LL, 4LL}, 3, -5LL, (int64_t[]){4LL, -5LL, 4LL, -5LL, 4LL}, 5);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, (int64_t[]){0}, 0, 4LL, (int64_t[]){0}, 0);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(103, (int64_t[]){4LL}, 1, 8LL, (int64_t[]){4LL}, 1);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, (int64_t[]){9LL, 3LL}, 2, 6LL, (int64_t[]){9LL, 6LL, 3LL}, 3);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(105, (int64_t[]){5LL, 5LL}, 2, 5LL, (int64_t[]){5LL, 5LL, 5LL}, 3);
    printf("ok 105 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, (int64_t[]){1LL, 1LL, 2LL, 2LL, 3LL, 3LL}, 6, 4LL, (int64_t[]){1LL, 4LL, 1LL, 4LL, 2LL, 4LL, 2LL, 4LL, 3LL, 4LL, 3LL}, 11);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, (int64_t[]){2LL, 3LL, 3LL, 2LL}, 4, 3LL, (int64_t[]){2LL, 3LL, 3LL, 3LL, 3LL, 3LL, 2LL}, 7);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, (int64_t[]){0}, 0, 0LL, (int64_t[]){0}, 0);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, (int64_t[]){5LL}, 1, 2LL, (int64_t[]){5LL}, 1);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, (int64_t[]){2LL, 3LL, 4LL}, 3, 1LL, (int64_t[]){2LL, 1LL, 3LL, 1LL, 4LL}, 5);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, (int64_t[]){5LL, 6LL, 7LL, 8LL}, 4, 5LL, (int64_t[]){5LL, 5LL, 6LL, 5LL, 7LL, 5LL, 8LL}, 7);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, (int64_t[]){1LL, 2LL, 4LL, 4LL}, 4, 3LL, (int64_t[]){1LL, 3LL, 2LL, 3LL, 4LL, 3LL, 4LL}, 7);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(113, (int64_t[]){1LL, 2LL, 3LL, 4LL, 1LL}, 5, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, 3LL, 0LL, 4LL, 0LL, 1LL}, 9);
    printf("ok 113 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, (int64_t[]){1LL, 2LL, 4LL, 4LL}, 4, 2LL, (int64_t[]){1LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL}, 7);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(115, (int64_t[]){7LL, 3LL, 6LL, 8LL, 4LL, 2LL, 1LL, 3LL}, 8, -1LL, (int64_t[]){7LL, -1LL, 3LL, -1LL, 6LL, -1LL, 8LL, -1LL, 4LL, -1LL, 2LL, -1LL, 1LL, -1LL, 3LL}, 15);
    printf("ok 115 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(116, (int64_t[]){4LL, 1LL, 1LL, 2LL, 3LL}, 5, 4LL, (int64_t[]){4LL, 4LL, 1LL, 4LL, 1LL, 4LL, 2LL, 4LL, 3LL}, 9);
    printf("ok 116 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(117, (int64_t[]){3LL, 6LL, 2LL, 5LL, 1LL}, 5, 0LL, (int64_t[]){3LL, 0LL, 6LL, 0LL, 2LL, 0LL, 5LL, 0LL, 1LL}, 9);
    printf("ok 117 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(118, (int64_t[]){-1LL, 1LL, -2LL, -3LL}, 4, -3LL, (int64_t[]){-1LL, -3LL, 1LL, -3LL, -2LL, -3LL, -3LL}, 7);
    printf("ok 118 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(119, (int64_t[]){1LL, 2LL, 3LL}, 3, 4LL, (int64_t[]){1LL, 4LL, 2LL, 4LL, 3LL}, 5);
    printf("ok 119 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(120, (int64_t[]){4LL, 1LL, 2LL, 3LL, 3LL}, 5, 7LL, (int64_t[]){4LL, 7LL, 1LL, 7LL, 2LL, 7LL, 3LL, 7LL, 3LL}, 9);
    printf("ok 120 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(121, (int64_t[]){10LL, -2LL, 5LL, 10LL, -5LL, 2LL, 10LL}, 7, -8LL, (int64_t[]){10LL, -8LL, -2LL, -8LL, 5LL, -8LL, 10LL, -8LL, -5LL, -8LL, 2LL, -8LL, 10LL}, 13);
    printf("ok 121 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(122, (int64_t[]){1LL, 1LL, 1LL, 1LL, 1LL}, 5, 0LL, (int64_t[]){1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 1LL}, 9);
    printf("ok 122 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(123, (int64_t[]){4LL, 4LL}, 2, 4LL, (int64_t[]){4LL, 4LL, 4LL}, 3);
    printf("ok 123 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(124, (int64_t[]){4LL, 1LL, 2LL, 3LL}, 4, 6LL, (int64_t[]){4LL, 6LL, 1LL, 6LL, 2LL, 6LL, 3LL}, 7);
    printf("ok 124 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(125, (int64_t[]){1LL, 1LL, 4LL, 4LL}, 4, -2LL, (int64_t[]){1LL, -2LL, 1LL, -2LL, 4LL, -2LL, 4LL}, 7);
    printf("ok 125 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(126, (int64_t[]){4LL, 1LL, 2LL, 3LL, 3LL, 4LL}, 6, 3LL, (int64_t[]){4LL, 3LL, 1LL, 3LL, 2LL, 3LL, 3LL, 3LL, 3LL, 3LL, 4LL}, 11);
    printf("ok 126 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(127, (int64_t[]){-1LL, -2LL, -3LL}, 3, 2LL, (int64_t[]){-1LL, 2LL, -2LL, 2LL, -3LL}, 5);
    printf("ok 127 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(128, (int64_t[]){4LL, 1LL, 2LL, 3LL, 3LL, 4LL}, 6, 10000LL, (int64_t[]){4LL, 10000LL, 1LL, 10000LL, 2LL, 10000LL, 3LL, 10000LL, 3LL, 10000LL, 4LL}, 11);
    printf("ok 128 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(129, (int64_t[]){3LL, 1LL, 2LL, 3LL, 4LL}, 5, 10000LL, (int64_t[]){3LL, 10000LL, 1LL, 10000LL, 2LL, 10000LL, 3LL, 10000LL, 4LL}, 9);
    printf("ok 129 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(130, (int64_t[]){3LL, 4LL, 4LL, 4LL}, 4, 3LL, (int64_t[]){3LL, 3LL, 4LL, 3LL, 4LL, 3LL, 4LL}, 7);
    printf("ok 130 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(131, (int64_t[]){-1LL, -2LL, -3LL, -3LL}, 4, 2LL, (int64_t[]){-1LL, 2LL, -2LL, 2LL, -3LL, 2LL, -3LL}, 7);
    printf("ok 131 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(132, (int64_t[]){3LL, 2LL, 3LL, 4LL}, 4, 10000LL, (int64_t[]){3LL, 10000LL, 2LL, 10000LL, 3LL, 10000LL, 4LL}, 7);
    printf("ok 132 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(133, (int64_t[]){-48LL, 4LL, 1LL, 2LL, 3LL}, 5, 3LL, (int64_t[]){-48LL, 3LL, 4LL, 3LL, 1LL, 3LL, 2LL, 3LL, 3LL}, 9);
    printf("ok 133 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(134, (int64_t[]){3LL, -8LL, 3LL, 4LL}, 4, -48LL, (int64_t[]){3LL, -48LL, -8LL, -48LL, 3LL, -48LL, 4LL}, 7);
    printf("ok 134 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(135, (int64_t[]){4LL, 1LL, 2LL, 3LL, 3LL, -5LL}, 6, 10000LL, (int64_t[]){4LL, 10000LL, 1LL, 10000LL, 2LL, 10000LL, 3LL, 10000LL, 3LL, 10000LL, -5LL}, 11);
    printf("ok 135 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(136, (int64_t[]){-22LL, 1LL, 2LL, 18LL}, 4, 5LL, (int64_t[]){-22LL, 5LL, 1LL, 5LL, 2LL, 5LL, 18LL}, 7);
    printf("ok 136 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(137, (int64_t[]){7LL, 3LL, 6LL, 8LL, 4LL, 2LL, 1LL, 3LL, 4LL}, 9, -1LL, (int64_t[]){7LL, -1LL, 3LL, -1LL, 6LL, -1LL, 8LL, -1LL, 4LL, -1LL, 2LL, -1LL, 1LL, -1LL, 3LL, -1LL, 4LL}, 17);
    printf("ok 137 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(138, (int64_t[]){1LL, 2LL, 4LL}, 3, -1LL, (int64_t[]){1LL, -1LL, 2LL, -1LL, 4LL}, 5);
    printf("ok 138 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(139, (int64_t[]){4LL}, 1, 9LL, (int64_t[]){4LL}, 1);
    printf("ok 139 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(140, (int64_t[]){1LL, 2LL, 4LL, 4LL, 1LL}, 5, 2LL, (int64_t[]){1LL, 2LL, 2LL, 2LL, 4LL, 2LL, 4LL, 2LL, 1LL}, 9);
    printf("ok 140 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(141, (int64_t[]){1LL, 2LL, 4LL}, 3, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, 4LL}, 5);
    printf("ok 141 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(142, (int64_t[]){4LL, 4LL, 4LL}, 3, 4LL, (int64_t[]){4LL, 4LL, 4LL, 4LL, 4LL}, 5);
    printf("ok 142 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(143, (int64_t[]){1LL, 2LL}, 2, 0LL, (int64_t[]){1LL, 0LL, 2LL}, 3);
    printf("ok 143 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(144, (int64_t[]){1LL, 1LL, 2LL, 3LL}, 4, 0LL, (int64_t[]){1LL, 0LL, 1LL, 0LL, 2LL, 0LL, 3LL}, 7);
    printf("ok 144 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(145, (int64_t[]){3LL, -8LL, 4LL, 4LL}, 4, -48LL, (int64_t[]){3LL, -48LL, -8LL, -48LL, 4LL, -48LL, 4LL}, 7);
    printf("ok 145 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(146, (int64_t[]){2LL, 3LL, 4LL}, 3, 4LL, (int64_t[]){2LL, 4LL, 3LL, 4LL, 4LL}, 5);
    printf("ok 146 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(147, (int64_t[]){3LL, 2LL, 3LL, 4LL, 3LL}, 5, 19LL, (int64_t[]){3LL, 19LL, 2LL, 19LL, 3LL, 19LL, 4LL, 19LL, 3LL}, 9);
    printf("ok 147 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(148, (int64_t[]){10LL, -2LL, 5LL, 10LL, -5LL, 2LL, 10LL}, 7, -9LL, (int64_t[]){10LL, -9LL, -2LL, -9LL, 5LL, -9LL, 10LL, -9LL, -5LL, -9LL, 2LL, -9LL, 10LL}, 13);
    printf("ok 148 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(149, (int64_t[]){-1LL, 1LL, -2LL, -2LL, -3LL}, 5, 10000LL, (int64_t[]){-1LL, 10000LL, 1LL, 10000LL, -2LL, 10000LL, -2LL, 10000LL, -3LL}, 9);
    printf("ok 149 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0003(void) {
    test_check(150, (int64_t[]){-22LL, 1LL, 2LL, 18LL, 1LL}, 5, 5LL, (int64_t[]){-22LL, 5LL, 1LL, 5LL, 2LL, 5LL, 18LL, 5LL, 1LL}, 9);
    printf("ok 150 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(151, (int64_t[]){3LL, -8LL, 3LL, 4LL, -8LL}, 5, -48LL, (int64_t[]){3LL, -48LL, -8LL, -48LL, 3LL, -48LL, 4LL, -48LL, -8LL}, 9);
    printf("ok 151 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(152, (int64_t[]){-22LL, 1LL, 2LL, -52LL}, 4, 5LL, (int64_t[]){-22LL, 5LL, 1LL, 5LL, 2LL, 5LL, -52LL}, 7);
    printf("ok 152 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(153, (int64_t[]){1LL, 2LL, 4LL, 4LL}, 4, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, 4LL, 0LL, 4LL}, 7);
    printf("ok 153 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(154, (int64_t[]){1LL, 2LL, -9LL, 4LL, 4LL}, 5, 0LL, (int64_t[]){1LL, 0LL, 2LL, 0LL, -9LL, 0LL, 4LL, 0LL, 4LL}, 9);
    printf("ok 154 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(155, (int64_t[]){1LL, 1LL, 1LL, 2LL, 1LL}, 5, 0LL, (int64_t[]){1LL, 0LL, 1LL, 0LL, 1LL, 0LL, 2LL, 0LL, 1LL}, 9);
    printf("ok 155 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    puts("OK");
    return 0;
}
