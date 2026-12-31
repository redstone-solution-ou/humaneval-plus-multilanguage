#include <inttypes.h>

static void test_print_array(const int64_t *a, size_t n)
{
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL (length %zu)", n);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *arr, size_t n,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = sort_array(arr, n, &len);
    bool ok = len == expected_len && (result != NULL || len == 0);

    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (len > expected_len) {
            fprintf(stderr, "an array of length %zu", len);
        } else {
            test_print_array(result, len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
