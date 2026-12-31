static void test_print_array(const int64_t *items, size_t len)
{
    if (items == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)items[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *arr, size_t arr_len, size_t k,
                       const int64_t *expected, size_t expected_len)
{
    size_t result_len = 0;
    int64_t *result = maximum(arr, arr_len, k, &result_len);

    bool ok = result_len == expected_len && (result != NULL || expected_len == 0);
    for (size_t i = 0; ok && i < expected_len; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_len != expected_len) {
            fprintf(stderr, "length %zu, expected length %zu, expected ",
                    result_len, expected_len);
        } else {
            test_print_array(result, result_len);
            fprintf(stderr, ", expected ");
        }
        test_print_array(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
