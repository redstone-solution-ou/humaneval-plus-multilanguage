#include <inttypes.h>

static void test_print_array(const int64_t *items, size_t size)
{
    if (items == NULL && size > 0) {
        fprintf(stderr, "NULL (size %zu)", size);
        return;
    }
    if (size > 2) {
        fprintf(stderr, "an array of invalid size %zu", size);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < size; i++) {
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *arr, size_t arr_size,
                       const int64_t *expected, size_t expected_size)
{
    size_t size = 0;
    int64_t *result = pluck(arr, arr_size, &size);

    bool ok = size == expected_size && (size == 0 || result != NULL);
    for (size_t i = 0; ok && i < size; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_array(result, size);
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_size);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
