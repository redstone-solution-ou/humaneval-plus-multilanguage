static void test_print_strings(const char *const *a, size_t n)
{
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL (length %zu)", n);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < n; i++) {
        if (i > 0) {
            fprintf(stderr, ", ");
        }
        if (a[i] == NULL) {
            fprintf(stderr, "NULL");
        } else {
            fprintf(stderr, "\"%s\"", a[i]);
        }
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const char *const *lst, size_t n,
                       const char *const *expected, size_t expected_len)
{
    size_t len = 0;
    char **result = odd_count(lst, n, &len);

    if (len != expected_len) {
        fprintf(stderr, "case %d: got length %zu, expected length %zu, expected ",
                c, len, expected_len);
        test_print_strings(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    bool ok = result != NULL || len == 0;
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i] != NULL && strcmp(result[i], expected[i]) == 0;
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_strings((const char *const *)result, len);
        fprintf(stderr, ", expected ");
        test_print_strings(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }

    for (size_t i = 0; i < len; i++) {
        free(result[i]);
    }
    free(result);
}
