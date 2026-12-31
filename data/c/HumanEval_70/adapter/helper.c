#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%" PRId64, i == 0 ? "" : ", ", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *lst, size_t len,
                       const int64_t *expected, size_t expected_len)
{
    size_t result_len = 0;
    int64_t *result = strange_sort_list(lst, len, &result_len);

    if (result == NULL && result_len != 0) {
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
            /* The reported length may be wrong: do not read past the expected size. */
            fprintf(stderr, "an array of length %zu", result_len);
        } else {
            test_print_array(result, result_len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
