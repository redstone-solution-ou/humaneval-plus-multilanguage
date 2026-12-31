static void test_print_array(const int64_t *a, size_t n)
{
    if (a == NULL && n > 0) {
        fprintf(stderr, "NULL (length %zu)", n);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < n; i++) {
        fprintf(stderr, "%s%lld", i > 0 ? ", " : "", (long long)a[i]);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *l, size_t n,
                       const int64_t *expected, size_t expected_len)
{
    size_t len = 0;
    int64_t *result = sort_third(l, n, &len);

    bool ok = len == expected_len && (len == 0 || result != NULL);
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
