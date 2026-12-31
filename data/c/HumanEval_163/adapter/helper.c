#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i ? ", " : "", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, int64_t a, int64_t b,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = generate_integers(a, b, &len);

    if (result == NULL && len > 0) {
        fprintf(stderr, "case %d: got NULL with length %zu, expected ", c, len);
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = len == expected_len;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (len > 100) {
            fprintf(stderr, "(length %zu, first items) ", len);
        }
        /* The result has at most 4 valid items, so a wrong length is not
           trusted for more than a few items. */
        test_print_array(result, len > 100 ? 4 : len);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
