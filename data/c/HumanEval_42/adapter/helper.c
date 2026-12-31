#include <inttypes.h>

static void test_print_array(const int64_t *a, size_t n)
{
    fputc('{', stderr);
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", a[i]);
    }
    fputc('}', stderr);
}

static void test_check(int c, const int64_t *l, size_t n,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = incr_list(l, n, &len);
    bool ok = len == expected_len && (result != NULL || expected_len == 0);
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result == NULL) {
            fprintf(stderr, "NULL (length %zu)", len);
        } else if (len != expected_len) {
            /* The length is wrong, so do not trust it to read the buffer. */
            fprintf(stderr, "an array of length %zu", len);
        } else {
            test_print_array(result, len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, " (length %zu)\n", expected_len);
        exit(1);
    }
    free(result);
}
