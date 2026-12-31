#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t size)
{
    fprintf(stderr, "{");
    for (size_t i = 0; i < size; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *array, size_t size,
                       const int64_t *expected, size_t expected_size)
{
    size_t result_size = SIZE_MAX;
    int64_t *result = sort_array(array, size, &result_size);

    bool ok = result_size == expected_size
              && (result != NULL || expected_size == 0);
    for (size_t i = 0; ok && i < expected_size; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result == NULL) {
            fprintf(stderr, "NULL");
        } else {
            /* Print no more items than expected: the size may be wrong. */
            size_t shown = result_size < expected_size ? result_size : expected_size;
            test_print_array(result, shown);
            if (shown < result_size) {
                fprintf(stderr, " (first %zu items)", shown);
            }
        }
        fprintf(stderr, " with size %zu, expected ", result_size);
        test_print_array(expected, expected_size);
        fprintf(stderr, " with size %zu\n", expected_size);
        exit(1);
    }
    free(result);
}
