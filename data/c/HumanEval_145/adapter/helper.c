#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t len)
{
    if (items == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++)
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *nums, size_t nums_len,
                       const int64_t *expected, size_t expected_len)
{
    size_t out_len = 0;
    int64_t *result = order_by_points(nums, nums_len, &out_len);
    bool ok = out_len == expected_len && (result != NULL || out_len == 0);

    for (size_t i = 0; ok && i < expected_len; i++)
        ok = result[i] == expected[i];

    if (!ok) {
        if (out_len != expected_len) {
            /* The length is wrong, so the buffer may not be readable. */
            fprintf(stderr, "case %d: got an array of length %zu", c, out_len);
        } else {
            fprintf(stderr, "case %d: got ", c);
            test_print_array(result, out_len);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_len);
        fprintf(stderr, " (length %zu)\n", expected_len);
        exit(1);
    }
    free(result);
}
