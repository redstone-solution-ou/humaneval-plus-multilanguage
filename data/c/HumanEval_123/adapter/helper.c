#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    if (items == NULL) {
        fprintf(stderr, "NULL");
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, int64_t n, const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = get_odd_collatz(n, &len);
    bool ok = result != NULL && len == expected_len;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: get_odd_collatz(%" PRId64 ") returned ", c, n);
        test_print_array(result, len);
        fprintf(stderr, " (length %zu), expected ", len);
        test_print_array(expected, expected_len);
        fprintf(stderr, " (length %zu)\n", expected_len);
        exit(1);
    }
    free(result);
}
