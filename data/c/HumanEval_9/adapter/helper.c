static void test_print_array(const int64_t *items, size_t size)
{
    fprintf(stderr, "[");
    for (size_t i = 0; i < size; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *numbers, size_t size,
                       const int64_t *expected, size_t expected_size)
{
    size_t result_size = SIZE_MAX;
    int64_t *result = rolling_max(numbers, size, &result_size);

    bool readable = result_size == expected_size
                    && (result != NULL || expected_size == 0);
    bool ok = readable;
    for (size_t i = 0; ok && i < expected_size; i++) {
        ok = result[i] == expected[i];
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (readable) {
            test_print_array(result, result_size);
        } else if (result == NULL) {
            fprintf(stderr, "NULL (size %zu)", result_size);
        } else {
            fprintf(stderr, "an array of size %zu", result_size);
        }
        fprintf(stderr, ", expected ");
        test_print_array(expected, expected_size);
        fprintf(stderr, " (size %zu)\n", expected_size);
        exit(1);
    }
    free(result);
}
