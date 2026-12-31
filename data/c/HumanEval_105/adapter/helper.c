static void test_print_strs(const char *const *items, size_t len)
{
    if (items == NULL && len > 0) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    fprintf(stderr, "[");
    for (size_t i = 0; i < len; i++) {
        if (i > 0) {
            fprintf(stderr, ", ");
        }
        if (items[i] == NULL) {
            fprintf(stderr, "NULL");
        } else {
            fprintf(stderr, "\"%s\"", items[i]);
        }
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const int64_t *arr, size_t n,
                       const char *const *expected, size_t expected_len)
{
    size_t len = 0;
    const char **result = by_length(arr, n, &len);
    bool ok = len == expected_len && (result != NULL || len == 0);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_strs(result, len);
        fprintf(stderr, ", expected ");
        test_print_strs(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
