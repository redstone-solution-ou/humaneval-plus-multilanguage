#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i == 0 ? "" : ", ", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *l1, size_t l1_len, const int64_t *l2, size_t l2_len,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = common(l1, l1_len, l2, l2_len, &len);

    if (result == NULL && len != 0) {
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
        test_print_array(result, len);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
