#include "solution.c"
#include <math.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void test_print_coords(const coord_t *coords, size_t len)
{
    if (len > 0 && coords == NULL) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    if (len > 1000) {
        fprintf(stderr, "an array of length %zu", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s{%lld, %lld}", i > 0 ? ", " : "",
                (long long)coords[i].row, (long long)coords[i].col);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *const *lst, const size_t *row_lens, size_t n_rows, int64_t x,
                       const coord_t *expected, size_t expected_len)
{
    size_t len = SIZE_MAX; /* detects a length that is never set */
    coord_t *result = get_row(lst, row_lens, n_rows, x, &len);

    bool ok = len == expected_len && (len == 0 || result != NULL);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i].row == expected[i].row && result[i].col == expected[i].col;
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_coords(result, len);
        fprintf(stderr, ", expected ");
        test_print_coords(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}

static void hep_chunk_0000(void) {
    test_check(0, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 1LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 1LL}}, (size_t[]){6LL, 6LL, 6LL}, 3, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 4LL}, {1LL, 0LL}, {2LL, 5LL}, {2LL, 0LL}}, 5);
    printf("ok 0 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(1, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}}, (size_t[]){6LL, 6LL, 6LL, 6LL, 6LL, 6LL}, 6, 2LL, (coord_t[]){{0LL, 1LL}, {1LL, 1LL}, {2LL, 1LL}, {3LL, 1LL}, {4LL, 1LL}, {5LL, 1LL}}, 6);
    printf("ok 1 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(2, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 1LL, 3LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 1LL, 4LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 1LL, 5LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 1LL, 6LL}, (int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL, 1LL}}, (size_t[]){6LL, 6LL, 6LL, 6LL, 6LL, 6LL, 6LL}, 7, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 1LL}, {2LL, 0LL}, {3LL, 2LL}, {3LL, 0LL}, {4LL, 3LL}, {4LL, 0LL}, {5LL, 4LL}, {5LL, 0LL}, {6LL, 5LL}, {6LL, 0LL}}, 12);
    printf("ok 2 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(3, (const int64_t *[]){0}, (size_t[]){0}, 0, 1LL, (coord_t[]){0}, 0);
    printf("ok 3 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(4, (const int64_t *[]){(int64_t[]){1LL}}, (size_t[]){1LL}, 1, 2LL, (coord_t[]){0}, 0);
    printf("ok 4 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(5, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){0LL, 1LL, 3LL}, 3, 3LL, (coord_t[]){{2LL, 2LL}}, 1);
    printf("ok 5 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(6, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL}, 4, 10LL, (coord_t[]){0}, 0);
    printf("ok 6 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(7, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}}, (size_t[]){3LL, 3LL}, 2, 5LL, (coord_t[]){{1LL, 1LL}}, 1);
    printf("ok 7 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(8, (const int64_t *[]){(int64_t[]){1LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}}, (size_t[]){2LL, 3LL, 4LL}, 3, 1LL, (coord_t[]){{0LL, 1LL}, {0LL, 0LL}, {1LL, 0LL}}, 3);
    printf("ok 8 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(9, (const int64_t *[]){(int64_t[]){1LL, 0LL, 4LL}, (int64_t[]){4LL, 8LL, -1LL, 1LL}, (int64_t[]){0LL}, (int64_t[]){5LL, 5LL, 5LL, -3LL}}, (size_t[]){3LL, 4LL, 1LL, 4LL}, 4, 0LL, (coord_t[]){{0LL, 1LL}, {2LL, 0LL}}, 2);
    printf("ok 9 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(10, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0}, (int64_t[]){0LL, 0LL, 0LL}}, (size_t[]){5LL, 3LL, 9LL, 0LL, 3LL}, 5, 0LL, (coord_t[]){{0LL, 4LL}, {0LL, 3LL}, {0LL, 2LL}, {0LL, 1LL}, {0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}, {4LL, 2LL}, {4LL, 1LL}, {4LL, 0LL}}, 10);
    printf("ok 10 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(11, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}, (int64_t[]){7LL, 8LL}}, (size_t[]){3LL, 3LL, 2LL}, 3, 3LL, (coord_t[]){{0LL, 2LL}}, 1);
    printf("ok 11 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(12, (const int64_t *[]){0}, (size_t[]){0}, 0, 5LL, (coord_t[]){0}, 0);
    printf("ok 12 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(13, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, 1LL, (coord_t[]){0}, 0);
    printf("ok 13 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(14, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 3LL, 4LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}, (int64_t[]){7LL, 8LL, 9LL, 10LL, 11LL}}, (size_t[]){2LL, 3LL, 4LL, 5LL}, 4, 4LL, (coord_t[]){{1LL, 2LL}, {2LL, 0LL}}, 2);
    printf("ok 14 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(15, (const int64_t *[]){(int64_t[]){1LL, 1LL, 1LL, 1LL}, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL}, (int64_t[]){3LL, 3LL, 3LL}, (int64_t[]){4LL, 4LL}, (int64_t[]){5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL}}, (size_t[]){4LL, 5LL, 3LL, 2LL, 8LL}, 5, 5LL, (coord_t[]){{4LL, 7LL}, {4LL, 6LL}, {4LL, 5LL}, {4LL, 4LL}, {4LL, 3LL}, {4LL, 2LL}, {4LL, 1LL}, {4LL, 0LL}}, 8);
    printf("ok 15 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(16, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 3LL, 4LL}, (int64_t[]){4LL, 5LL, 6LL, 6LL, 7LL}, (int64_t[]){4LL, 5LL, 6LL, 6LL, 7LL}, (int64_t[]){7LL, 8LL, 9LL, 10LL, 11LL}, (int64_t[]){2LL, 3LL, 4LL}}, (size_t[]){2LL, 3LL, 5LL, 5LL, 5LL, 3LL}, 6, 4LL, (coord_t[]){{1LL, 2LL}, {2LL, 0LL}, {3LL, 0LL}, {5LL, 2LL}}, 4);
    printf("ok 16 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(17, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, 6LL, (coord_t[]){0}, 0);
    printf("ok 17 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(18, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0}, (int64_t[]){0LL, 0LL, 0LL}}, (size_t[]){5LL, 3LL, 9LL, 0LL, 3LL}, 5, -1LL, (coord_t[]){0}, 0);
    printf("ok 18 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(19, (const int64_t *[]){(int64_t[]){3LL, 1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}}, (size_t[]){4LL, 3LL}, 2, 5LL, (coord_t[]){{1LL, 1LL}}, 1);
    printf("ok 19 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(20, (const int64_t *[]){(int64_t[]){1LL, 1LL, 1LL, 1LL}, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL}, (int64_t[]){3LL, 3LL, 3LL}, (int64_t[]){4LL, 4LL}, (int64_t[]){5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL, 5LL}, (int64_t[]){2LL, 2LL, 2LL, 2LL, 2LL}}, (size_t[]){4LL, 5LL, 3LL, 2LL, 8LL, 5LL}, 6, 5LL, (coord_t[]){{4LL, 7LL}, {4LL, 6LL}, {4LL, 5LL}, {4LL, 4LL}, {4LL, 3LL}, {4LL, 2LL}, {4LL, 1LL}, {4LL, 0LL}}, 8);
    printf("ok 20 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(21, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL}, 4, 6LL, (coord_t[]){0}, 0);
    printf("ok 21 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(22, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0LL, 1LL, 1LL}, (int64_t[]){0}}, (size_t[]){0LL, 3LL, 0LL}, 3, 0LL, (coord_t[]){{1LL, 0LL}}, 1);
    printf("ok 22 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(23, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 3LL, 4LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}, (int64_t[]){7LL, 8LL, 9LL, 10LL, 11LL}, (int64_t[]){7LL, 8LL, 9LL, 10LL, 11LL}}, (size_t[]){2LL, 3LL, 4LL, 5LL, 5LL}, 5, 4LL, (coord_t[]){{1LL, 2LL}, {2LL, 0LL}}, 2);
    printf("ok 23 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(25, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0LL, 1LL, 1LL}, (int64_t[]){0}}, (size_t[]){0LL, 3LL, 0LL}, 3, -1LL, (coord_t[]){0}, 0);
    printf("ok 25 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(26, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 3LL, 4LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}, (int64_t[]){7LL, 8LL, 9LL, 10LL, 11LL}}, (size_t[]){2LL, 3LL, 4LL, 5LL}, 4, 9LL, (coord_t[]){{3LL, 2LL}}, 1);
    printf("ok 26 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(27, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0}, (int64_t[]){-1LL, 0LL, 0LL, 0LL, 0LL}}, (size_t[]){5LL, 3LL, 9LL, 0LL, 5LL}, 5, 3LL, (coord_t[]){{2LL, 3LL}}, 1);
    printf("ok 27 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(28, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){7LL, 8LL, 7LL}}, (size_t[]){3LL, 3LL}, 2, 3LL, (coord_t[]){{0LL, 2LL}}, 1);
    printf("ok 28 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(30, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0LL, 0LL, 0LL}}, (size_t[]){5LL, 3LL, 9LL, 3LL}, 4, -1LL, (coord_t[]){0}, 0);
    printf("ok 30 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(31, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}}, (size_t[]){5LL, 3LL, 9LL, 3LL, 9LL}, 5, 0LL, (coord_t[]){{0LL, 4LL}, {0LL, 3LL}, {0LL, 2LL}, {0LL, 1LL}, {0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}, {3LL, 2LL}, {3LL, 1LL}, {3LL, 0LL}, {4LL, 0LL}}, 11);
    printf("ok 31 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(32, (const int64_t *[]){(int64_t[]){3LL, 1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}, (int64_t[]){3LL, 1LL, 2LL, 3LL}}, (size_t[]){4LL, 3LL, 4LL}, 3, 5LL, (coord_t[]){{1LL, 1LL}}, 1);
    printf("ok 32 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(33, (const int64_t *[]){(int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 1LL, 2LL}, (int64_t[]){0LL, 1LL, 2LL, 3LL, 4LL, 5LL, 6LL, 7LL, 8LL}, (int64_t[]){0LL, 0LL, 0LL}, (int64_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, (int64_t[]){0LL, 0LL, 0LL}}, (size_t[]){5LL, 3LL, 9LL, 3LL, 5LL, 3LL}, 6, -1LL, (coord_t[]){0}, 0);
    printf("ok 33 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(34, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){-3LL, 35LL, 54LL, 0LL, -3LL, -92LL, 68LL, 7LL}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 8LL, 0LL, 0LL}, 5, 0LL, (coord_t[]){{2LL, 3LL}}, 1);
    printf("ok 34 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(35, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 3LL, 4LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}}, (size_t[]){2LL, 3LL, 4LL}, 3, 9LL, (coord_t[]){0}, 0);
    printf("ok 35 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(36, (const int64_t *[]){(int64_t[]){3LL, 1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}}, (size_t[]){4LL, 3LL}, 2, 8LL, (coord_t[]){0}, 0);
    printf("ok 36 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(37, (const int64_t *[]){(int64_t[]){1LL, 1LL}, (int64_t[]){1LL, 11LL, 3LL}, (int64_t[]){1LL, 11LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL, 7LL}}, (size_t[]){2LL, 3LL, 3LL, 4LL}, 4, 1LL, (coord_t[]){{0LL, 1LL}, {0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}}, 4);
    printf("ok 37 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(38, (const int64_t *[]){(int64_t[]){3LL, 1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}, (int64_t[]){3LL, 1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}}, (size_t[]){4LL, 3LL, 4LL, 3LL}, 4, 5LL, (coord_t[]){{1LL, 1LL}, {3LL, 1LL}}, 2);
    printf("ok 38 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(39, (const int64_t *[]){(int64_t[]){0LL}}, (size_t[]){1LL}, 1, 1LL, (coord_t[]){0}, 0);
    printf("ok 39 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(40, (const int64_t *[]){(int64_t[]){1LL}}, (size_t[]){1LL}, 1, 1LL, (coord_t[]){{0LL, 0LL}}, 1);
    printf("ok 40 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(41, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 3LL, 2LL, 1LL}, (int64_t[]){2LL, 1LL, 1LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 1LL}, {2LL, 3LL}, {2LL, 0LL}, {3LL, 2LL}, {3LL, 1LL}}, 6);
    printf("ok 41 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(42, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 7LL, (coord_t[]){0}, 0);
    printf("ok 42 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(43, (const int64_t *[]){(int64_t[]){1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){12LL}, 1, 5LL, (coord_t[]){{0LL, 11LL}, {0LL, 9LL}, {0LL, 7LL}, {0LL, 5LL}, {0LL, 3LL}, {0LL, 1LL}}, 6);
    printf("ok 43 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(44, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, 1LL, (coord_t[]){0}, 0);
    printf("ok 44 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(45, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, 10LL, (coord_t[]){0}, 0);
    printf("ok 45 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(46, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL}, 4, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}, {3LL, 0LL}}, 4);
    printf("ok 46 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(47, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL}, 4, 2LL, (coord_t[]){0}, 0);
    printf("ok 47 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(48, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 2LL, (coord_t[]){{0LL, 1LL}, {1LL, 1LL}, {2LL, 1LL}, {3LL, 1LL}, {4LL, 1LL}}, 5);
    printf("ok 48 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(49, (const int64_t *[]){(int64_t[]){2LL, 0LL}}, (size_t[]){2LL}, 1, 1LL, (coord_t[]){0}, 0);
    printf("ok 49 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(50, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 3LL, (coord_t[]){{0LL, 2LL}, {1LL, 0LL}, {2LL, 2LL}, {3LL, 0LL}, {4LL, 2LL}}, 5);
    printf("ok 50 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(51, (const int64_t *[]){(int64_t[]){0}}, (size_t[]){0LL}, 1, 1LL, (coord_t[]){0}, 0);
    printf("ok 51 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0001(void) {
    test_check(52, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 10LL, (coord_t[]){0}, 0);
    printf("ok 52 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(53, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL}, 2, 0LL, (coord_t[]){0}, 0);
    printf("ok 53 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(54, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 10LL, (coord_t[]){0}, 0);
    printf("ok 54 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(55, (const int64_t *[]){(int64_t[]){0}}, (size_t[]){0LL}, 1, 0LL, (coord_t[]){0}, 0);
    printf("ok 55 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(56, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 4LL, 4LL, 3LL, 3LL}, 6, 3LL, (coord_t[]){{0LL, 2LL}, {1LL, 0LL}, {2LL, 3LL}, {3LL, 3LL}, {4LL, 0LL}, {5LL, 2LL}}, 6);
    printf("ok 56 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(57, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL}, 2, -98LL, (coord_t[]){0}, 0);
    printf("ok 57 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(58, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 62LL, (coord_t[]){0}, 0);
    printf("ok 58 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(59, (const int64_t *[]){(int64_t[]){0LL}}, (size_t[]){1LL}, 1, 0LL, (coord_t[]){{0LL, 0LL}}, 1);
    printf("ok 59 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(60, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL}, 4, 1LL, (coord_t[]){0}, 0);
    printf("ok 60 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(61, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, -27LL, (coord_t[]){0}, 0);
    printf("ok 61 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(62, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, -27LL, (coord_t[]){0}, 0);
    printf("ok 62 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(63, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, 0LL, (coord_t[]){0}, 0);
    printf("ok 63 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(64, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){0LL, 0LL, 1LL, 1LL, 1LL}, 5, 0LL, (coord_t[]){0}, 0);
    printf("ok 64 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(65, (const int64_t *[]){(int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 4LL, 4LL, 3LL, 3LL}, 5, 7LL, (coord_t[]){0}, 0);
    printf("ok 65 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(66, (const int64_t *[]){(int64_t[]){1LL, 3LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 62LL, (coord_t[]){0}, 0);
    printf("ok 66 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(67, (const int64_t *[]){(int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){4LL, 3LL}, 2, -27LL, (coord_t[]){0}, 0);
    printf("ok 67 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(68, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 4LL, (coord_t[]){0}, 0);
    printf("ok 68 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(69, (const int64_t *[]){(int64_t[]){1LL, 2LL, 7LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 7LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL, 2LL}, 6, 10LL, (coord_t[]){0}, 0);
    printf("ok 69 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(70, (const int64_t *[]){(int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 4LL, 3LL, 3LL}, 4, 8LL, (coord_t[]){0}, 0);
    printf("ok 70 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(71, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL}, 3, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}}, 3);
    printf("ok 71 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(72, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 8LL, (coord_t[]){0}, 0);
    printf("ok 72 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(73, (const int64_t *[]){(int64_t[]){1LL, 5LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 10LL, (coord_t[]){0}, 0);
    printf("ok 73 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(74, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 9LL, (coord_t[]){0}, 0);
    printf("ok 74 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(75, (const int64_t *[]){(int64_t[]){0}}, (size_t[]){0LL}, 1, 7LL, (coord_t[]){0}, 0);
    printf("ok 75 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(76, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 49LL, (coord_t[]){0}, 0);
    printf("ok 76 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(77, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL, 3LL}, 5, 0LL, (coord_t[]){0}, 0);
    printf("ok 77 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(78, (const int64_t *[]){(int64_t[]){1LL, 0LL, 0LL}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){3LL, 0LL, 0LL, 0LL, 0LL, 0LL}, 6, 1LL, (coord_t[]){{0LL, 0LL}}, 1);
    printf("ok 78 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(79, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 5LL, (coord_t[]){0}, 0);
    printf("ok 79 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(80, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL, 3LL}, 5, 9LL, (coord_t[]){0}, 0);
    printf("ok 80 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(81, (const int64_t *[]){(int64_t[]){0LL}}, (size_t[]){1LL}, 1, 9LL, (coord_t[]){0}, 0);
    printf("ok 81 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(82, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 1LL, 3LL}, (int64_t[]){1LL, 2LL, 1LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 4LL, 4LL, 3LL, 3LL, 3LL, 3LL}, 8, 5LL, (coord_t[]){0}, 0);
    printf("ok 82 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(83, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 34LL, (coord_t[]){0}, 0);
    printf("ok 83 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(84, (const int64_t *[]){0}, (size_t[]){0}, 0, -89LL, (coord_t[]){0}, 0);
    printf("ok 84 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(85, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, 2LL, (coord_t[]){0}, 0);
    printf("ok 85 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(86, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL}, 4, 5LL, (coord_t[]){0}, 0);
    printf("ok 86 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(87, (const int64_t *[]){0}, (size_t[]){0}, 0, 10LL, (coord_t[]){0}, 0);
    printf("ok 87 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(88, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){2LL, 1LL, 1LL}}, (size_t[]){2LL, 3LL, 3LL}, 3, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 1LL}, {2LL, 2LL}, {2LL, 1LL}}, 4);
    printf("ok 88 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(89, (const int64_t *[]){(int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){3LL, 2LL, 2LL}, (int64_t[]){1LL, 2LL, 9LL, 3LL}, (int64_t[]){3LL, 2LL, 2LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 4LL, 3LL, 3LL}, 5, 8LL, (coord_t[]){0}, 0);
    printf("ok 89 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(90, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL}, 4, -27LL, (coord_t[]){0}, 0);
    printf("ok 90 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(92, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, 62LL, (coord_t[]){0}, 0);
    printf("ok 92 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(93, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL, 0LL}, 6, -98LL, (coord_t[]){0}, 0);
    printf("ok 93 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(94, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 34LL, (coord_t[]){0}, 0);
    printf("ok 94 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(95, (const int64_t *[]){(int64_t[]){0}}, (size_t[]){0LL}, 1, 6LL, (coord_t[]){0}, 0);
    printf("ok 95 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(96, (const int64_t *[]){0}, (size_t[]){0}, 0, 6LL, (coord_t[]){0}, 0);
    printf("ok 96 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(97, (const int64_t *[]){(int64_t[]){1LL, 5LL, 3LL, 5LL, -66LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){12LL}, 1, 5LL, (coord_t[]){{0LL, 11LL}, {0LL, 9LL}, {0LL, 7LL}, {0LL, 5LL}, {0LL, 3LL}, {0LL, 1LL}}, 6);
    printf("ok 97 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(98, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL, 3LL}, 6, 3LL, (coord_t[]){{0LL, 2LL}, {1LL, 0LL}, {2LL, 2LL}, {3LL, 0LL}, {4LL, 2LL}, {5LL, 0LL}}, 6);
    printf("ok 98 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(99, (const int64_t *[]){(int64_t[]){4LL, 3LL, 2LL, 5LL}}, (size_t[]){4LL}, 1, -27LL, (coord_t[]){0}, 0);
    printf("ok 99 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(100, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 1LL, 3LL}, (int64_t[]){1LL, 2LL, 1LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 4LL, 4LL, 3LL, 3LL, 3LL}, 7, 5LL, (coord_t[]){0}, 0);
    printf("ok 100 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(101, (const int64_t *[]){(int64_t[]){1LL, 0LL, 0LL}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){3LL, 0LL, 0LL, 0LL, 0LL, 0LL}, 6, 9LL, (coord_t[]){0}, 0);
    printf("ok 101 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(102, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 74LL, (coord_t[]){0}, 0);
    printf("ok 102 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0002(void) {
    test_check(103, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL, 3LL}, 6, 4LL, (coord_t[]){0}, 0);
    printf("ok 103 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(104, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL}, 5, 45LL, (coord_t[]){0}, 0);
    printf("ok 104 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(106, (const int64_t *[]){(int64_t[]){0LL, 1LL, 0LL, 1LL, 1LL, 0LL, 1LL, 0LL}, (int64_t[]){1LL, 0LL, 0LL}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){8LL, 3LL, 0LL, 0LL, 0LL, 0LL, 0LL}, 7, 1LL, (coord_t[]){{0LL, 6LL}, {0LL, 4LL}, {0LL, 3LL}, {0LL, 1LL}, {1LL, 0LL}}, 5);
    printf("ok 106 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(107, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL}, 4, -26LL, (coord_t[]){0}, 0);
    printf("ok 107 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(108, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 1LL}}, (size_t[]){2LL, 2LL, 3LL, 2LL}, 4, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 1LL}, {1LL, 0LL}, {2LL, 1LL}, {3LL, 1LL}, {3LL, 0LL}}, 6);
    printf("ok 108 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(109, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 4LL, 5LL}, (int64_t[]){4LL, 3LL, 2LL, 4LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 5LL, 5LL, 3LL, 3LL}, 6, 62LL, (coord_t[]){0}, 0);
    printf("ok 109 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(110, (const int64_t *[]){(int64_t[]){-6LL, -38LL, 25LL, 3LL, 45LL}}, (size_t[]){5LL}, 1, 0LL, (coord_t[]){0}, 0);
    printf("ok 110 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(111, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, -98LL, (coord_t[]){0}, 0);
    printf("ok 111 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(112, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, 0LL, (coord_t[]){0}, 0);
    printf("ok 112 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(114, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){3LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){1LL, 2LL, 3LL}}, (size_t[]){3LL, 3LL, 3LL, 3LL, 3LL, 3LL}, 6, 2LL, (coord_t[]){{0LL, 1LL}, {1LL, 1LL}, {2LL, 1LL}, {3LL, 1LL}, {4LL, 1LL}, {5LL, 1LL}}, 6);
    printf("ok 114 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(115, (const int64_t *[]){0}, (size_t[]){0}, 0, -1LL, (coord_t[]){0}, 0);
    printf("ok 115 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(116, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL}, 2, 13LL, (coord_t[]){0}, 0);
    printf("ok 116 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(117, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, -73LL, (coord_t[]){0}, 0);
    printf("ok 117 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(118, (const int64_t *[]){(int64_t[]){0}}, (size_t[]){0LL}, 1, 8LL, (coord_t[]){0}, 0);
    printf("ok 118 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(119, (const int64_t *[]){(int64_t[]){1LL, 5LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 44LL, (coord_t[]){0}, 0);
    printf("ok 119 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(120, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL}, 4, 0LL, (coord_t[]){0}, 0);
    printf("ok 120 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(121, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, -1LL, (coord_t[]){0}, 0);
    printf("ok 121 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(122, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL}, 4, 4LL, (coord_t[]){0}, 0);
    printf("ok 122 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(123, (const int64_t *[]){(int64_t[]){5LL}}, (size_t[]){1LL}, 1, 5LL, (coord_t[]){{0LL, 0LL}}, 1);
    printf("ok 123 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(124, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){4LL, 5LL, 6LL}, (int64_t[]){7LL, 8LL, 9LL}}, (size_t[]){3LL, 3LL, 3LL}, 3, 0LL, (coord_t[]){0}, 0);
    printf("ok 124 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(125, (const int64_t *[]){(int64_t[]){1LL, 1LL, 1LL}, (int64_t[]){1LL, 1LL, 1LL}, (int64_t[]){1LL, 1LL, 1LL}}, (size_t[]){3LL, 3LL, 3LL}, 3, 1LL, (coord_t[]){{0LL, 2LL}, {0LL, 1LL}, {0LL, 0LL}, {1LL, 2LL}, {1LL, 1LL}, {1LL, 0LL}, {2LL, 2LL}, {2LL, 1LL}, {2LL, 0LL}}, 9);
    printf("ok 125 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(126, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL, 4LL}, (int64_t[]){1LL, 2LL, 3LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){1LL}}, (size_t[]){4LL, 3LL, 2LL, 1LL}, 4, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}, {3LL, 0LL}}, 4);
    printf("ok 126 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(127, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL}, 3, 5LL, (coord_t[]){0}, 0);
    printf("ok 127 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(128, (const int64_t *[]){(int64_t[]){1LL, 2LL, 3LL, 4LL, 5LL}}, (size_t[]){5LL}, 1, 3LL, (coord_t[]){{0LL, 2LL}}, 1);
    printf("ok 128 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(129, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){2LL}, (int64_t[]){3LL}}, (size_t[]){1LL, 1LL, 1LL}, 3, 2LL, (coord_t[]){{1LL, 0LL}}, 1);
    printf("ok 129 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(131, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL}, 4, 6LL, (coord_t[]){{3LL, 2LL}}, 1);
    printf("ok 131 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(133, (const int64_t *[]){(int64_t[]){5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){11LL}, 1, 5LL, (coord_t[]){{0LL, 10LL}, {0LL, 8LL}, {0LL, 6LL}, {0LL, 4LL}, {0LL, 2LL}, {0LL, 0LL}}, 6);
    printf("ok 133 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(134, (const int64_t *[]){(int64_t[]){-59LL, 0LL}}, (size_t[]){2LL}, 1, 1LL, (coord_t[]){0}, 0);
    printf("ok 134 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(135, (const int64_t *[]){(int64_t[]){-59LL, 0LL}}, (size_t[]){2LL}, 1, 80LL, (coord_t[]){0}, 0);
    printf("ok 135 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(136, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 2LL, 2LL, 4LL, 3LL, 2LL}, 6, 6LL, (coord_t[]){{4LL, 2LL}}, 1);
    printf("ok 136 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(137, (const int64_t *[]){(int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}}, (size_t[]){2LL, 2LL}, 2, 80LL, (coord_t[]){0}, 0);
    printf("ok 137 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(139, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL, 1LL}, 5, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 0LL}, {3LL, 0LL}, {4LL, 0LL}}, 5);
    printf("ok 139 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(140, (const int64_t *[]){(int64_t[]){1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL, 3LL}}, (size_t[]){13LL}, 1, 0LL, (coord_t[]){0}, 0);
    printf("ok 140 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(141, (const int64_t *[]){(int64_t[]){5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, (int64_t[]){5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){11LL, 11LL}, 2, 4LL, (coord_t[]){0}, 0);
    printf("ok 141 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(142, (const int64_t *[]){0}, (size_t[]){0}, 0, 0LL, (coord_t[]){0}, 0);
    printf("ok 142 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(143, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 3LL, 2LL, 1LL}, (int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){1LL, 2LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL, 2LL}, 5, -95LL, (coord_t[]){0}, 0);
    printf("ok 143 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(144, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL}, 4, 9LL, (coord_t[]){0}, 0);
    printf("ok 144 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(145, (const int64_t *[]){(int64_t[]){1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 6LL, 5LL, 3LL}}, (size_t[]){14LL}, 1, 0LL, (coord_t[]){0}, 0);
    printf("ok 145 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(146, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 2LL, 1LL}, 4, 2LL, (coord_t[]){0}, 0);
    printf("ok 146 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(147, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 2LL, 2LL, 4LL, 3LL, 2LL}, 6, 7LL, (coord_t[]){0}, 0);
    printf("ok 147 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(148, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL, 1LL}, 5, 2LL, (coord_t[]){0}, 0);
    printf("ok 148 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(149, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL}, 4, 0LL, (coord_t[]){0}, 0);
    printf("ok 149 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(150, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 4LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 2LL, 4LL, 3LL, 2LL}, 6, 7LL, (coord_t[]){0}, 0);
    printf("ok 150 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(151, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){0}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 0LL, 1LL}, 4, 0LL, (coord_t[]){0}, 0);
    printf("ok 151 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(152, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL}, 2, 0LL, (coord_t[]){0}, 0);
    printf("ok 152 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(153, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){1LL, 1LL}}, (size_t[]){1LL, 1LL, 2LL, 2LL, 2LL}, 5, 3LL, (coord_t[]){0}, 0);
    printf("ok 153 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(154, (const int64_t *[]){(int64_t[]){1LL}}, (size_t[]){1LL}, 1, 10LL, (coord_t[]){0}, 0);
    printf("ok 154 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(155, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 2LL, 4LL, 3LL, 2LL}, 6, 7LL, (coord_t[]){0}, 0);
    printf("ok 155 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(156, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 2LL, 2LL, 4LL, 3LL, 2LL}, 6, 5LL, (coord_t[]){{3LL, 3LL}}, 1);
    printf("ok 156 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(157, (const int64_t *[]){(int64_t[]){80LL, 2LL, 1LL}, (int64_t[]){80LL, 2LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){80LL, 2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){80LL, 2LL, 1LL}}, (size_t[]){3LL, 3LL, 2LL, 3LL, 4LL, 3LL, 3LL}, 7, 5LL, (coord_t[]){{4LL, 3LL}}, 1);
    printf("ok 157 HEP_OK_TOKEN\n"); fflush(stdout);
}

static void hep_chunk_0003(void) {
    test_check(158, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 2LL, 4LL, 3LL, 2LL, 2LL}, 7, 7LL, (coord_t[]){0}, 0);
    printf("ok 158 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(159, (const int64_t *[]){0}, (size_t[]){0}, 0, 2LL, (coord_t[]){0}, 0);
    printf("ok 159 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(160, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){11LL, 1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 2LL, 1LL, 1LL}, 5, 2LL, (coord_t[]){0}, 0);
    printf("ok 160 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(161, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 2LL, 4LL, 2LL}, 5, 8LL, (coord_t[]){0}, 0);
    printf("ok 161 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(162, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 2LL, 1LL}, 4, 7LL, (coord_t[]){0}, 0);
    printf("ok 162 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(163, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){1LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){1LL, 1LL, 2LL, 2LL, 1LL, 2LL}, 6, 11LL, (coord_t[]){0}, 0);
    printf("ok 163 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(164, (const int64_t *[]){(int64_t[]){2LL, 0LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 0LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 0LL, 1LL}}, (size_t[]){3LL, 2LL, 3LL, 4LL, 3LL, 3LL}, 6, 6LL, (coord_t[]){{4LL, 2LL}}, 1);
    printf("ok 164 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(165, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 3LL, 2LL, 1LL}, (int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){1LL, 2LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL, 2LL}, 5, -96LL, (coord_t[]){0}, 0);
    printf("ok 165 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(166, (const int64_t *[]){(int64_t[]){-59LL, 0LL}, (int64_t[]){-59LL, 0LL}}, (size_t[]){2LL, 2LL}, 2, 80LL, (coord_t[]){0}, 0);
    printf("ok 166 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(167, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){0}}, (size_t[]){0LL, 1LL, 1LL, 1LL, 0LL}, 5, 1LL, (coord_t[]){{1LL, 0LL}, {2LL, 0LL}, {3LL, 0LL}}, 3);
    printf("ok 167 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(168, (const int64_t *[]){(int64_t[]){2LL, 2LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 2LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 2LL}, (int64_t[]){2LL, 2LL}}, (size_t[]){2LL, 2LL, 2LL, 4LL, 3LL, 2LL, 2LL}, 7, 5LL, (coord_t[]){{3LL, 3LL}}, 1);
    printf("ok 168 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(169, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){11LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 2LL, 1LL}, 4, 2LL, (coord_t[]){0}, 0);
    printf("ok 169 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(170, (const int64_t *[]){(int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 3LL, 2LL, 1LL}, (int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){1LL, 2LL}}, (size_t[]){2LL, 3LL, 4LL, 3LL, 2LL, 2LL}, 6, 11LL, (coord_t[]){0}, 0);
    printf("ok 170 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(171, (const int64_t *[]){0}, (size_t[]){0}, 0, -96LL, (coord_t[]){0}, 0);
    printf("ok 171 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(172, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){11LL, 1LL}}, (size_t[]){1LL, 1LL, 2LL}, 3, 0LL, (coord_t[]){0}, 0);
    printf("ok 172 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(173, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){-59LL, 11LL, 1LL}}, (size_t[]){1LL, 1LL, 3LL}, 3, 0LL, (coord_t[]){0}, 0);
    printf("ok 173 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(174, (const int64_t *[]){0}, (size_t[]){0}, 0, -59LL, (coord_t[]){0}, 0);
    printf("ok 174 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(175, (const int64_t *[]){(int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}}, (size_t[]){2LL, 2LL, 2LL}, 3, 81LL, (coord_t[]){0}, 0);
    printf("ok 175 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(176, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){-59LL, 11LL, 1LL}}, (size_t[]){1LL, 1LL, 3LL}, 3, 1LL, (coord_t[]){{0LL, 0LL}, {1LL, 0LL}, {2LL, 2LL}}, 3);
    printf("ok 176 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(177, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){11LL, 1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 2LL, 2LL, 2LL, 1LL}, 5, 2LL, (coord_t[]){0}, 0);
    printf("ok 177 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(178, (const int64_t *[]){(int64_t[]){2LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL}, (int64_t[]){2LL}}, (size_t[]){1LL, 2LL, 1LL, 4LL, 3LL, 1LL, 1LL}, 7, 5LL, (coord_t[]){{3LL, 3LL}}, 1);
    printf("ok 178 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(179, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 3LL, 2LL, 4LL, 3LL, 2LL}, 7, 7LL, (coord_t[]){0}, 0);
    printf("ok 179 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(181, (const int64_t *[]){(int64_t[]){1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, (int64_t[]){1LL, 5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){12LL, 12LL}, 2, 5LL, (coord_t[]){{0LL, 11LL}, {0LL, 9LL}, {0LL, 7LL}, {0LL, 5LL}, {0LL, 3LL}, {0LL, 1LL}, {1LL, 11LL}, {1LL, 9LL}, {1LL, 7LL}, {1LL, 5LL}, {1LL, 3LL}, {1LL, 1LL}}, 12);
    printf("ok 181 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(182, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){-59LL, 11LL, 1LL}}, (size_t[]){1LL, 1LL, 3LL}, 3, 81LL, (coord_t[]){0}, 0);
    printf("ok 182 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(183, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL, 1LL}, 5, 0LL, (coord_t[]){0}, 0);
    printf("ok 183 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(184, (const int64_t *[]){(int64_t[]){1LL}}, (size_t[]){1LL}, 1, 0LL, (coord_t[]){0}, 0);
    printf("ok 184 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(185, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){0}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 0LL, 1LL}, 4, -28LL, (coord_t[]){0}, 0);
    printf("ok 185 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(186, (const int64_t *[]){(int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}}, (size_t[]){2LL, 2LL}, 2, -32LL, (coord_t[]){0}, 0);
    printf("ok 186 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(187, (const int64_t *[]){(int64_t[]){5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}, (int64_t[]){5LL, 3LL, 5LL, 7LL, 5LL, 9LL, 5LL, 11LL, 5LL, 13LL, 5LL}}, (size_t[]){11LL, 11LL}, 2, 5LL, (coord_t[]){{0LL, 10LL}, {0LL, 8LL}, {0LL, 6LL}, {0LL, 4LL}, {0LL, 2LL}, {0LL, 0LL}, {1LL, 10LL}, {1LL, 8LL}, {1LL, 6LL}, {1LL, 4LL}, {1LL, 2LL}, {1LL, 0LL}}, 12);
    printf("ok 187 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(188, (const int64_t *[]){(int64_t[]){1LL, 1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){2LL, 1LL, 1LL, 1LL, 2LL, 1LL}, 6, 2LL, (coord_t[]){0}, 0);
    printf("ok 188 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(189, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){0}, (int64_t[]){1LL}}, (size_t[]){0LL, 1LL, 1LL, 1LL, 0LL, 1LL}, 6, 1LL, (coord_t[]){{1LL, 0LL}, {2LL, 0LL}, {3LL, 0LL}, {5LL, 0LL}}, 4);
    printf("ok 189 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(190, (const int64_t *[]){(int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){0LL, 0LL, 0LL, 0LL, 0LL}, 5, -32LL, (coord_t[]){0}, 0);
    printf("ok 190 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(191, (const int64_t *[]){(int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL, 1LL}}, (size_t[]){3LL, 2LL, 3LL, 4LL, 3LL, 3LL}, 6, 6LL, (coord_t[]){{4LL, 2LL}}, 1);
    printf("ok 191 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(192, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL}, 3, 9LL, (coord_t[]){0}, 0);
    printf("ok 192 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(193, (const int64_t *[]){0}, (size_t[]){0}, 0, 79LL, (coord_t[]){0}, 0);
    printf("ok 193 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(194, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){2LL, 1LL, 3LL}, (int64_t[]){1LL, 3LL, 2LL, 1LL}, (int64_t[]){2LL, 1LL, 1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 3LL, 4LL, 3LL, 1LL}, 5, -96LL, (coord_t[]){0}, 0);
    printf("ok 194 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(195, (const int64_t *[]){(int64_t[]){-59LL}}, (size_t[]){1LL}, 1, 1LL, (coord_t[]){0}, 0);
    printf("ok 195 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(196, (const int64_t *[]){0}, (size_t[]){0}, 0, -58LL, (coord_t[]){0}, 0);
    printf("ok 196 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(198, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){0}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 0LL, 1LL}, 4, -1LL, (coord_t[]){0}, 0);
    printf("ok 198 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(199, (const int64_t *[]){(int64_t[]){-59LL, 0LL}, (int64_t[]){-59LL, 0LL}, (int64_t[]){-59LL, 0LL}}, (size_t[]){2LL, 2LL, 2LL}, 3, 80LL, (coord_t[]){0}, 0);
    printf("ok 199 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(200, (const int64_t *[]){(int64_t[]){2LL}, (int64_t[]){1LL}, (int64_t[]){11LL, 1LL}, (int64_t[]){1LL}, (int64_t[]){2LL}}, (size_t[]){1LL, 1LL, 2LL, 1LL, 1LL}, 5, 2LL, (coord_t[]){{0LL, 0LL}, {4LL, 0LL}}, 2);
    printf("ok 200 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(201, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 3LL, 2LL, 5LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 5LL, 3LL, 2LL, 5LL, 3LL, 2LL, 2LL}, 8, 7LL, (coord_t[]){0}, 0);
    printf("ok 201 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(202, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){1LL, 2LL}, (int64_t[]){1LL, 1LL}}, (size_t[]){1LL, 1LL, 2LL, 2LL, 2LL}, 5, 2LL, (coord_t[]){{3LL, 1LL}}, 1);
    printf("ok 202 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(203, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){4LL, 3LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 3LL, 2LL, 5LL, 3LL, 5LL, 2LL, 2LL}, 8, 7LL, (coord_t[]){0}, 0);
    printf("ok 203 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(206, (const int64_t *[]){(int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){4LL, 3LL, 2LL, 5LL}, (int64_t[]){2LL, 1LL, 6LL}, (int64_t[]){2LL, 1LL}, (int64_t[]){1LL, 2LL, 2LL, 2LL}, (int64_t[]){2LL, 1LL}}, (size_t[]){2LL, 4LL, 2LL, 4LL, 3LL, 2LL, 4LL, 2LL}, 8, 7LL, (coord_t[]){0}, 0);
    printf("ok 206 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(207, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){0LL}, (int64_t[]){1LL}, (int64_t[]){0LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL, 1LL}, 5, 2LL, (coord_t[]){0}, 0);
    printf("ok 207 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(208, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL, 1LL}, (int64_t[]){79LL, 2LL}, (int64_t[]){1LL, 1LL}}, (size_t[]){1LL, 1LL, 2LL, 2LL, 2LL}, 5, 3LL, (coord_t[]){0}, 0);
    printf("ok 208 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(209, (const int64_t *[]){(int64_t[]){0LL}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}, (int64_t[]){0}}, (size_t[]){1LL, 0LL, 0LL, 0LL, 0LL}, 5, -32LL, (coord_t[]){0}, 0);
    printf("ok 209 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(210, (const int64_t *[]){(int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}, (int64_t[]){1LL}}, (size_t[]){1LL, 1LL, 1LL, 1LL}, 4, 81LL, (coord_t[]){0}, 0);
    printf("ok 210 HEP_OK_TOKEN\n"); fflush(stdout);
    test_check(211, (const int64_t *[]){(int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}, (int64_t[]){1LL, 0LL}}, (size_t[]){2LL, 2LL, 2LL, 2LL}, 4, 81LL, (coord_t[]){0}, 0);
    printf("ok 211 HEP_OK_TOKEN\n"); fflush(stdout);
}

int main(void) {
    hep_chunk_0000();
    hep_chunk_0001();
    hep_chunk_0002();
    hep_chunk_0003();
    puts("OK");
    return 0;
}
