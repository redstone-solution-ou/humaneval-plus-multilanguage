#include <inttypes.h>

static void test_print_array(const int64_t *a, size_t len)
{
    if (a == NULL) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *const *grid, size_t n, int64_t k,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = min_path(grid, n, k, &len);
    bool ok = len == expected_len && (len == 0 || result != NULL);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_array(result, len);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
